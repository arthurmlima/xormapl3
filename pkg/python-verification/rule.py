from free import freesets, cols

def matching(k):
    F=[f for _,_,_,f in freesets(k)]
    mR={}
    def aug(i,seen):
        for j in F[i]:
            if j in seen: continue
            seen.add(j)
            if j not in mR or aug(mR[j],seen):
                mR[j]=i; return True
        return False
    for i in range(len(F)): aug(i,set())
    return len(mR), len(F)

print("k   #cols  empty-free-cols  max-distinct-matching")
for k in [4,5,6,7,8,9,12,15,16,17,31,32,63,64,96,128,192,256]:
    fs=freesets(k)
    empty=[ell for ell,s,P,f in fs if not f]
    m,n=matching(k)
    print(f"{k:4d} {n:5d}  {str(empty):16s} {m}/{n}{'  PERFECT' if m==n else '  DEFICIENT'}")

print()
print("central anti-diagonal ell=k-1 (s=k+1) free set:")
for k in [7,8,9,16,17,32,33]:
    for ell,s,P,f in freesets(k):
        if s==k+1: print(f"  k={k:3d}: free={f}")
