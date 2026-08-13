from free import freesets
import math
def cost(k):
    fs=freesets(k)
    # linear core: distinct pair-XORs (shared), then per-column XOR tree
    pairs=set(); fanin=[]
    for ell,s,P,f in fs:
        for r,c in P: pairs.add((r,c))
        fanin.append(len(P))          # column XORs over pair signals
    # LUT6 packing of an n-input XOR tree: ceil((n-1)/5)
    def lut_xor(n): return 0 if n<=1 else math.ceil((n-1)/5)
    core = sum(lut_xor(n) for n in fanin)
    pairluts = 0                      # p = b_r xor b_c folds into the column LUT
    tri = 2*(k-2)                     # 2 layers, 1 LUT per bit (AND+XOR fits one LUT6)
    chi3 = 3
    return len(pairs), max(fanin), core, core+chi3, core+tri
print(f"{'k':>4} {'pairs':>6} {'maxfan':>7} {'coreLUT':>8} {'paper':>7} {'mine':>6} {'delta%':>7}")
for k in (64,96,128,160,192,224,256):
    p,mf,core,pa,mi = cost(k)
    print(f"{k:4d} {p:6d} {mf:7d} {core:8d} {pa:7d} {mi:6d} {100*(mi-pa)/pa:6.1f}%")
