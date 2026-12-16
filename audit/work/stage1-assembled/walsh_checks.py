import numpy as np
from scipy.stats import norm
from scipy.integrate import quad
rng = np.random.default_rng(20261216)

# (1) g(lam) = E|sqrt(lam) + sqrt(1-lam) Z| vs sqrt(2/pi)
def g(lam):
    mu, sg = np.sqrt(lam), np.sqrt(1 - lam)
    if sg == 0:
        return mu
    t = mu / sg
    return sg * (np.sqrt(2/np.pi) * np.exp(-t*t/2) + t * (2*norm.cdf(t) - 1))
base = np.sqrt(2/np.pi)
lams = np.concatenate([np.logspace(-6, -1, 11), np.linspace(0.1, 1, 19)])
vals = np.array([g(l) for l in lams])
print("min over grid of g(lam)-sqrt(2/pi):", (vals - base).min(), "monotone:", bool(np.all(np.diff(vals) > 0)))
for l in [1e-3, 1e-2]:
    t2 = l/(1-l)
    print("lam", l, "g-base", g(l)-base, "pred base*t^4/12", base*t2*t2/12)

def fwht(a):
    a = a.copy(); h = 1; n = a.shape[0]
    while h < n:
        a = a.reshape(-1, 2, h)
        a = np.stack([a[:, 0] + a[:, 1], a[:, 0] - a[:, 1]], axis=1).reshape(n)
        h *= 2
    return a

# (2) Walsh order 4^6: bent signing b(x,y)=x.y on F_2^6 x F_2^6
m2 = 12; N = 1 << m2
idx = np.arange(N); x = idx >> 6; y = idx & 63
bent = np.array([bin(int(a & b)).count("1") & 1 for a, b in zip(x, y)])
eps_all = 1 - 2*bent
print("bent check |WHT| const:", np.unique(np.abs(fwht(eps_all.astype(float)))))
for lam in [0.05, 0.25, 0.5, 0.9, 1.0]:
    k = int(round(lam*N)); res = []
    for _ in range(20):
        S = rng.choice(N, k, replace=False)
        v = np.zeros(N); v[S] = eps_all[S]
        Xcol = fwht(v)  # sum_i eps_i h_i(j)
        res.append(np.abs(Xcol).sum() / (N*np.sqrt(k)))
    print(f"4^6 lam={lam}: normalized G mean {np.mean(res):.4f} sd {np.std(res):.4f}  predicted {g(k/N):.4f}  base {base:.4f}")

# (3) Walsh 2^m: max load of pairs i^j=x in S vs D; witness E|X| on s=2L rows
for m in [12]:
    N = 1 << m
    for k in [16, 32, 64, 128, 256, 512]:
        D = 1 + k*k/N + np.log(N)/np.log(2 + N*np.log(N)/k**2)
        Ls = []; wit = []
        for _ in range(20):
            S = rng.choice(N, k, replace=False)
            ind = np.zeros(N); ind[S] = 1
            # load(x) = #ordered pairs (i,i^x) both in S /2 via XOR-convolution
            conv = fwht(fwht(ind)**2) / N
            conv[0] = 0
            L = int(conv.max() // 2); xs = int(conv.argmax()); Ls.append(L)
            Sset = set(S.tolist()); reps = [i for i in S if (i ^ xs) in Sset and i < (i ^ xs)]
            T = reps + [i ^ xs for i in reps]
            v = np.zeros(N); v[T] = 1/np.sqrt(len(T))
            wit.append(np.abs(fwht(v)).mean())
        print(f"N={N} k={k}: D={D:.2f}  maxload mean {np.mean(Ls):.2f} (min {min(Ls)}, max {max(Ls)})  witness E|X| mean {np.mean(wit):.3f} vs {base:.3f}")
