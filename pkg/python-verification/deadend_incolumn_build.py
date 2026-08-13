import itertools, random
from ref import cols_for_k

def disjoint_check(k):
    for s,P in cols_for_k(k):
        seen=set()
        for r,c in P:
            if r in seen or c in seen: return False,s
            seen.add(r); seen.add(c)
    return True,None

def assign_m(cols, k):
    """distinct balancing bit per column via maximum bipartite matching (Hall)"""
    free=[sorted(set(range(k)) - {x for p in P for x in p}) for s,P in cols]
    matchR={}
    def try_aug(i,seen):
        for j in free[i]:
            if j in seen: continue
            seen.add(j)
            if j not in matchR or try_aug(matchR[j],seen):
                matchR[j]=i; return True
        return False
    for i in range(len(cols)):
        try_aug(i,set())
    m={}
    for j,i in matchR.items(): m[i]=j
    if len(m)<len(cols):
        return None, len(m)
    return m, len(m)

def promote(cols, t):
    """choose t pairs per column to become AND (all pairs in a column are disjoint)"""
    out=[]
    for s,P in cols:
        tt = min(t, max(0, len(P)-1)) if len(P)>1 else 0
        out.append((s, P[len(P)-tt:], P[:len(P)-tt]))   # (s, quad_pairs, lin_pairs)
    return out

def gf2_rank(rows, k):
    rows=list(rows); r=0
    for col in range(k):
        piv=None
        for i in range(r,len(rows)):
            if rows[i]>>col & 1: piv=i; break
        if piv is None: continue
        rows[r],rows[piv]=rows[piv],rows[r]
        for i in range(len(rows)):
            if i!=r and (rows[i]>>col & 1): rows[i]^=rows[r]
        r+=1
    return r

def linear_rows(spec, m, k):
    rows=[]
    for i,(s,Q,L) in enumerate(spec):
        v=0
        for r,c in L: v ^= (1<<r) | (1<<c)
        v ^= (1<<m[i])
        rows.append(v)
    return rows

def rank_complete(spec, m, k):
    rows = linear_rows(spec, m, k)
    taps = []
    while gf2_rank(rows,k) < k:
        best=None
        for i in range(k):
            for j in range(k):
                if j==m[i]: continue          # never cancel the balancing bit
                if (rows[i]>>j)&1: continue
                trial=list(rows); trial[i]^= (1<<j)
                if gf2_rank(trial,k) > gf2_rank(rows,k):
                    best=(i,j); break
            if best: break
        if not best: return None,None
        i,j=best; rows[i]^=(1<<j); taps.append((i,j))
    return rows, taps

def make_map(k, t):
    cols = cols_for_k(k)
    m,nm = assign_m(cols,k)
    if m is None: return None,None,None,None
    spec = promote(cols,t)
    rows, taps = rank_complete(spec,m,k)
    def F(b):
        out=0
        for i,(s,Q,L) in enumerate(spec):
            v=0
            for r,c in L: v ^= ((b>>r)&1) ^ ((b>>c)&1)
            for r,c in Q: v ^= ((b>>r)&1) & ((b>>c)&1)
            v ^= (b>>m[i])&1
            for (ti,tj) in taps:
                if ti==i: v ^= (b>>tj)&1
            out |= (v&1)<<i
        return out
    return F, spec, m, taps

for k in (8,12,16):
    ok,_=disjoint_check(k)
    for t in (1,2,3):
        F,spec,m,taps = make_map(k,t)
        img=[F(b) for b in range(1<<k)]
        bij = len(set(img))==(1<<k)
        w=[0]*k
        for v in img:
            for i in range(k): w[i]+= (v>>i)&1
        bal = all(x==(1<<(k-1)) for x in w)
        print(f"k={k} t={t} disjoint={ok} taps={len(taps)} bijective={bij} balanced={bal}")
