import itertools, sys
from math import comb

def cols_for_k(k, exclude0=True):
    lo = 1 if exclude0 else 0
    hi = k-1
    pairs = {}
    for r in range(lo, hi+1):
        for c in range(r+1, hi+1):
            pairs.setdefault(r+c, []).append((r,c))
    # paper window
    if k % 2 == 0:
        L, R = k//2 + 1, k//2 - 2
    else:
        L = R = (k-1)//2
    svals = list(range(k-L+2, k+R+2+1))
    svals = svals[:k]
    return [(s, sorted(pairs.get(s, []))) for s in svals]

def analyse(k):
    cols = cols_for_k(k)
    print(f"k={k}: {len(cols)} output columns, s={cols[0][0]}..{cols[-1][0]}")
    for s,P in cols:
        used = set()
        for r,c in P: used.add(r); used.add(c)
        free = sorted(set(range(k)) - used)
        print(f"  s={s:3d} |P|={len(P):2d} used={sorted(used)} free={free}")

analyse(8)
