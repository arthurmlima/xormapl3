import numpy as np, math
from free import freesets

def gf2_rank(rows,k):
    rows=list(rows); r=0
    for col in range(k):
        piv=next((i for i in range(r,len(rows)) if rows[i]>>col&1),None)
        if piv is None: continue
        rows[r],rows[piv]=rows[piv],rows[r]
        for i in range(len(rows)):
            if i!=r and rows[i]>>col&1: rows[i]^=rows[r]
        r+=1
    return r

def linear_core(k):
    rows=[]
    for ell,s,P,f in freesets(k):
        v=0
        for r,c in P: v ^= (1<<(r-1))|(1<<(c-1))
        rows.append(v)
    taps=[]
    while gf2_rank(rows,k)<k:
        cur=gf2_rank(rows,k); done=False
        for i in range(k):
            for j in range(k):
                if rows[i]>>j&1: continue
                t=list(rows); t[i]^=(1<<j)
                if gf2_rank(t,k)>cur:
                    rows[i]^=(1<<j); taps.append((i,j)); done=True; break
            if done: break
    return rows,taps

def popcount_arr(a):
    a=a.astype(np.uint64); c=np.zeros_like(a)
    x=a.copy()
    while x.any():
        c += (x & np.uint64(1)); x >>= np.uint64(1)
    return c.astype(np.int64)

def build_images(k, layers=2, rot=0, gap=(1,2), const=0):
    rows,taps=linear_core(k)
    N=1<<k
    b=np.arange(N,dtype=np.uint64)
    u=np.zeros(N,dtype=np.uint64)
    for i,rv in enumerate(rows):
        par = popcount_arr(b & np.uint64(rv)) & 1
        u |= (par.astype(np.uint64) << np.uint64(i))
    def bit(x,i): return (x >> np.uint64(i)) & np.uint64(1)
    def rotl(x,r):
        if r==0: return x
        m=np.uint64((1<<k)-1)
        return ((x << np.uint64(r)) | (x >> np.uint64(k-r))) & m
    g1,g2=gap
    src=u
    for L in range(1,layers+1):
        v=src.copy()
        if L%2==1:
            for i in range(k-max(g1,g2)):
                t = bit(src,i+g1) & bit(src,i+g2)
                v ^= (t ^ bit(v,i)) << np.uint64(i) if False else np.uint64(0)
                v = v ^ (t << np.uint64(i))
        else:
            for i in range(max(g1,g2),k):
                t = bit(src,i-g1) & bit(src,i-g2)
                v = v ^ (t << np.uint64(i))
        src = rotl(v,rot) if (rot and L<layers) else v
    src = src ^ np.uint64(const)
    return src.astype(np.int64), len(taps)

def cycles(img,k):
    N=1<<k; st=np.zeros(N,np.uint8); best=0; n=0; fixed=int((img==np.arange(N)).sum())
    lens=[]
    for s in range(N):
        if st[s]: continue
        path=[]; x=s
        while st[x]==0:
            st[x]=1; path.append(x); x=int(img[x])
        if st[x]==1:
            L=len(path)-path.index(x); lens.append(L); best=max(best,L); n+=1
        for p in path: st[p]=2
    return best,n,fixed,sorted(lens,reverse=True)[:4]

def anf_degree(f,k):
    a=f.copy()
    for i in range(k):
        step=1<<i
        idx=np.arange(len(a))
        m=(idx & step)!=0
        a[m]^=a[idx[m]^step]
    nz=np.nonzero(a)[0]
    if len(nz)==0: return 0
    return int(max(bin(int(x)).count('1') for x in nz))

def nonlinearity(f,k):
    w=(1-2*f.astype(np.int64))
    n=len(w)
    h=1
    while h<n:
        for s in range(0,n,h*2):
            x=w[s:s+h].copy(); y=w[s+h:s+2*h].copy()
            w[s:s+h]=x+y; w[s+h:s+2*h]=x-y
        h*=2
    return (1<<(k-1)) - int(np.abs(w).max())//2

def report(name,k,**kw):
    img,ntaps=build_images(k,**kw)
    N=1<<k
    bij=len(np.unique(img))==N
    bits=np.array([(img>>i)&1 for i in range(k)])
    w=bits.sum(axis=1)
    bal=bool((w==N//2).all())
    best,ncyc,fixed,top=cycles(img,k)
    degs=[anf_degree(bits[i].copy(),k) for i in range(k)]
    nls=[nonlinearity(bits[i].copy(),k) for i in range(k)]
    # worst pairwise correlation
    worst=0.5
    for i in range(k):
        for j in range(i+1,k):
            a=float((bits[i]==bits[j]).mean())
            if abs(a-0.5)>abs(worst-0.5): worst=a
    print(f"{name:28s} bij={bij} bal={bal} taps={ntaps} deg={min(degs)}-{max(degs)} "
          f"nl={min(nls)}-{max(nls)} cyc={100*best/N:5.2f}% n={ncyc} fix={fixed} corr={worst:.4f}")
    return best/N
