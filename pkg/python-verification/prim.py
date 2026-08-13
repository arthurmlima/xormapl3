# GF(2) polynomial + matrix tools: characteristic polynomial and primitivity
def pmul(a,b):
    r=0
    while b: 
        if b&1: r^=a
        a<<=1; b>>=1
    return r
def pmod(a,m):
    dm=m.bit_length()-1
    while a.bit_length()-1>=dm and a:
        a^= m<<(a.bit_length()-1-dm)
    return a
def ppow(a,e,m):
    r=1
    while e:
        if e&1: r=pmod(pmul(r,a),m)
        a=pmod(pmul(a,a),m); e>>=1
    return r
def is_irreducible(f):
    k=f.bit_length()-1
    x=2; t=x
    for i in range(1,k):
        t=pmod(pmul(t,t),f)          # x^(2^i)
        g=t^x
        # gcd(g,f)
        a,b=g,f
        while a:
            b=pmod(b,a) if a.bit_length()>0 else b
            a,b=pmod(b,a),a
        if b.bit_length()-1>0: return False
    t=pmod(pmul(t,t),f)
    return t==x

def factorize(n):
    f={}; d=2
    while d*d<=n:
        while n%d==0: f[d]=f.get(d,0)+1; n//=d
        d+=1
    if n>1: f[n]=f.get(n,0)+1
    return f

def is_primitive(f,k,fac=None):
    if not is_irreducible(f): return False
    N=(1<<k)-1
    fac = fac or factorize(N)
    for p in fac:
        if ppow(2,N//p,f)==1: return False
    return True

def apply(A,v,k):
    o=0
    for i in range(k):
        o |= (bin(A[i]&v).count('1')&1)<<i
    return o

def charpoly(A,k):
    # minimal polynomial of a generic vector via Krylov + GF(2) elimination
    import random
    for _ in range(12):
        v=random.getrandbits(k) or 1
        K=[]; x=v
        for _ in range(k+1):
            K.append(x); x=apply(A,x,k)
        # find least dependency
        basis={}; comb={}
        dep=None
        for idx,vec in enumerate(K):
            cur=vec; c=1<<idx
            for b in sorted(basis,reverse=True):
                if cur>>b&1: cur^=basis[b]; c^=comb[b]
            if cur==0:
                dep=c; break
            basis[cur.bit_length()-1]=cur; comb[cur.bit_length()-1]=c
        if dep and dep.bit_length()-1==k:
            return dep
    return None
