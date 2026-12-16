import numpy as np
from math import gcd
rng = np.random.default_rng(161226)

def ratio(f, inS):
    F = np.fft.fft(f) / len(f)
    E = np.abs(F)**2
    var = E[1:].sum()
    out = E[1:][~inS[1:]].sum()
    return out / var

def sample_S(n, gam):
    sz = int(np.floor(n**(1-gam)))
    S = rng.choice(np.arange(1, n), sz, replace=False)
    inS = np.zeros(n, bool); inS[S] = True
    return inS

def square_wave_best(n, inS, Kmax=40):
    best = (1.0, 0, None)
    y = np.arange(n)
    g0 = np.where(np.cos(2*np.pi*y/n) >= 0, 1.0, -1.0)
    for a in range(1, n):
        if gcd(a, n) != 1:
            continue
        K = 0
        while K < Kmax:
            j = ((2*K+1)*a) % n
            if inS[j] and inS[(-j) % n]:
                K += 1
            else:
                break
        if K >= max(1, best[1]):
            if K > best[1]:
                f = g0[(a*y) % n]
                best = (ratio(f, inS), K, a)
    return best

def alt_proj(n, inS, starts=5, iters=150):
    keep = inS.copy(); keep[0] = True
    best = 1.0
    for _ in range(starts):
        f = rng.choice([-1.0, 1.0], n)
        for _ in range(iters):
            F = np.fft.fft(f); F[~keep] = 0
            g = np.fft.ifft(F).real
            f = np.where(g >= 0, 1.0, -1.0)
            if f.var() == 0:
                break
        if f.var() > 0:
            best = min(best, ratio(f, inS))
    return best

for n in [65537, 65536, 60060]:
    for gam in [0.02, 0.05, 0.1]:
        inS = sample_S(n, gam)
        sq = square_wave_best(n, inS)
        ap = alt_proj(n, inS)
        insym = inS | np.roll(inS[::-1], 1)  # S u (-S)
        ap2 = alt_proj(n, insym, starts=3)
        print(f"n={n} gam={gam} |S|={inS.sum()} density={inS.sum()/n:.3f}: square-wave ratio {sq[0]:.4f} (K={sq[1]})  alt-proj {ap:.4f}  alt-proj S u -S {ap2:.4f}  32gam={32*gam:.2f}  lower 1e-23*gam")
