def window(k):
    if k%2==0: L,R = k//2+1, k//2-2
    else:      L=R=(k-1)//2
    return list(range(k-L, k+R+1))          # ell values

def cols(k):
    out=[]
    for ell in window(k):
        s=ell+2
        P=[(r,s-r) for r in range(1,k+1) if r < s-r <= k]
        out.append((ell,s,sorted(P)))
    return out

def freesets(k):
    res=[]
    for ell,s,P in cols(k):
        used={x for p in P for x in p}
        res.append((ell,s,P,sorted(set(range(1,k+1))-used)))
    return res

for ell,s,P,F in freesets(8):
    tag = "  <-- NO FREE BIT" if not F else ""
    print(f"ell={ell:2d} s={s:2d} |P|={len(P)}  P={P}")
    print(f"            free={F}{tag}")
