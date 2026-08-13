import numpy as np
from char import linear_core, popcount_arr, cycles, anf_degree, nonlinearity

def build(k, layers=2, t=1):
    rows,taps=linear_core(k); N=1<<k
    b=np.arange(N,dtype=np.uint64); u=np.zeros(N,dtype=np.uint64)
    for i,rv in enumerate(rows):
        u |= ((popcount_arr(b & np.uint64(rv)) & 1).astype(np.uint64) << np.uint64(i))
    def bit(x,i): return (x>>np.uint64(i))&np.uint64(1)
    src=u
    for L in range(1,layers+1):
        v=src.copy()
        need=2*t
        if L%2==1:
            for i in range(k-need):
                acc=np.zeros(N,dtype=np.uint64)
                for j in range(t):
                    acc ^= bit(src,i+1+2*j)&bit(src,i+2+2*j)
                v ^= acc<<np.uint64(i)
        else:
            for i in range(need,k):
                acc=np.zeros(N,dtype=np.uint64)
                for j in range(t):
                    acc ^= bit(src,i-1-2*j)&bit(src,i-2-2*j)
                v ^= acc<<np.uint64(i)
        src=v
    return src.astype(np.int64), len(taps)

def rep(name,k,**kw):
    img,nt=build(k,**kw); N=1<<k
    bits=np.array([(img>>i)&1 for i in range(k)])
    bij=len(np.unique(img))==N
    bal=bool((bits.sum(axis=1)==N//2).all())
    best,nc,fx,_=cycles(img,k)
    nls=[nonlinearity(bits[i].copy(),k) for i in range(k)]
    dg=[anf_degree(bits[i].copy(),k) for i in range(k)]
    ceil=(1<<(k-1))
    print(f"{name:24s} bij={bij} bal={bal} deg={min(dg)}-{max(dg)} "
          f"nl/2^(k-1)={min(nls)/ceil:.3f}-{max(nls)/ceil:.3f} cyc={100*best/N:5.2f}% fix={fx}")

for k in (12,14,16):
    print(f"=== k={k} ===")
    for ly in (1,2):
        for t in (1,2,3):
            rep(f"layers={ly} t={t}",k,layers=ly,t=t)
