from free import freesets

def gf2_rank(rows,k):
    rows=list(rows); r=0
    for col in range(k):
        piv=next((i for i in range(r,len(rows)) if rows[i]>>col&1), None)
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

def make(k, layers=2):
    rows,taps=linear_core(k)
    def L(b):
        u=0
        for i,rv in enumerate(rows):
            u |= (bin(rv & b).count('1')&1)<<i
        return u
    def Tup(u):                      # v_i = u_i ^ (u_{i+1} & u_{i+2})
        v=u
        for i in range(k-2):
            v ^= (((u>>(i+1))&1)&((u>>(i+2))&1))<<i
        return v
    def Tdn(u):                      # w_i = u_i ^ (u_{i-1} & u_{i-2})
        w=u
        for i in range(2,k):
            w ^= (((u>>(i-1))&1)&((u>>(i-2))&1))<<i
        return w
    def F(b):
        x=Tup(L(b))
        return Tdn(x) if layers==2 else x
    return F,taps

def cycles(F,k):
    N=1<<k; st=[0]*N; best=0; n=0
    for s in range(N):
        if st[s]: continue
        path=[]; x=s
        while st[x]==0: st[x]=1; path.append(x); x=F(x)
        if x in path:
            best=max(best,len(path)-path.index(x)); n+=1
        for p in path: st[p]=2
    return best,n

print("k  layers taps  bijective  balanced  longest_cycle(%)  #cycles")
for k in (8,12,16):
    for ly in (1,2):
        F,taps=make(k,ly)
        img=[F(b) for b in range(1<<k)]
        bij=len(set(img))==(1<<k)
        w=[sum((v>>i)&1 for v in img) for i in range(k)]
        bal=all(x==(1<<(k-1)) for x in w)
        L,n=cycles(F,k)
        print(f"{k:3d} {ly:5d} {len(taps):5d}  {str(bij):9s} {str(bal):9s} {100*L/(1<<k):8.2f}      {n}")
