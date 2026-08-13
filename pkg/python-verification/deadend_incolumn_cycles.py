from build import make_map
def cycles(F,k):
    N=1<<k; state=[0]*N; best=0; ncyc=0
    for s in range(N):
        if state[s]: continue
        path=[]; x=s
        while state[x]==0:
            state[x]=1; path.append(x); x=F(x)
        if x in path:
            L=len(path)-path.index(x); best=max(best,L); ncyc+=1
        for p in path: state[p]=2
    return best,ncyc
for k in (8,12,16):
    for t in (1,2):
        F,spec,m,taps=make_map(k,t)
        img=set(F(b) for b in range(1<<k))
        L,n=cycles(F,k)
        print(f"k={k} t={t}: image={len(img)}/{1<<k} ({100*len(img)/(1<<k):.1f}%) longest_cycle={L} ({100*L/(1<<k):.2f}%) cycles={n}")
