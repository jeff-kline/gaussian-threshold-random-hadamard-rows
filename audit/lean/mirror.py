"""Numeric mirror of the round-0 Lean statements (m <= 4). Run: nice ~/.venvs/claude/bin/python audit/lean/mirror.py"""
import itertools, math, random
import numpy as np

random.seed(1)
rng = np.random.default_rng(1)

def V(m): return list(itertools.product((0, 1), repeat=m))
def add(a, b): return tuple((x + y) % 2 for x, y in zip(a, b))
def dot(a, b): return sum(x * y for x, y in zip(a, b)) % 2
def h(x, y): return 1 if dot(x, y) == 0 else -1
fails = []
def check(name, ok, info=""):
    if not ok: fails.append((name, info))

# L1 two_law (identity with arbitrary real coefficients)
n1 = 0
for m in range(0, 5):
    Vm = V(m)
    for _ in range(200):
        l, t = random.randint(0, 4), random.randint(0, 4)
        u = random.choice(Vm)
        p = [random.choice(Vm) for _ in range(l)]
        r = [random.choice(Vm) for _ in range(t)]
        d = rng.normal(size=l); e = rng.normal(size=t); c = rng.normal()
        for y in Vm:
            lhs = c * (sum(d[i] * (h(p[i], y) + h(add(p[i], u), y)) for i in range(l)) + sum(e[j] * h(r[j], y) for j in range(t)))
            sj = sum(e[j] * h(r[j], y) for j in range(t))
            rhs = c * sj if dot(u, y) == 1 else c * (2 * sum(d[i] * h(p[i], y) for i in range(l)) + sj)
            check("two_law", abs(lhs - rhs) < 1e-9); n1 += 1
print("L1 two_law checks:", n1)

# L2 (a), (b): exact averages over all signings, x = 1/sqrt(s) and also random x
n2 = 0
for m in range(1, 5):
    Vm = V(m)
    for _ in range(25):
        l, t = random.randint(0, 2), random.randint(0, 3)
        s = 2 * l + t
        if s == 0: continue
        u = random.choice([v for v in Vm if any(v)])
        p = [random.choice(Vm) for _ in range(l)]
        r = [random.choice(Vm) for _ in range(t)]
        x = random.choice([1 / math.sqrt(s), random.uniform(0, 2)])
        w = p + [add(q, u) for q in p] + r
        A = 0
        for eps in itertools.product((1, -1), repeat=s):
            A += np.mean([math.cos(x * sum(eps[k] * h(w[k], y) for k in range(s))) for y in Vm])
        A /= 2 ** s
        check("a", abs(A - math.cos(x) ** s) < 1e-9, (m, l, t))
        B = 0
        for dl in itertools.product((1, -1), repeat=l):
            for ep in itertools.product((1, -1), repeat=t):
                B += np.mean([math.cos(x * (sum(dl[i] * (h(p[i], y) + h(add(p[i], u), y)) for i in range(l)) + sum(ep[j] * h(r[j], y) for j in range(t)))) for y in Vm])
        B /= 2 ** (l + t)
        check("b", abs(B - math.cos(x) ** t * (1 + math.cos(2 * x) ** l) / 2) < 1e-9, (m, l, t))
        n2 += 1
print("L2 (a),(b) instances:", n2)

# L2 (c) over all s < 200, all l with 2l <= s
n3 = 0; worst = 1e9
for s in range(1, 200):
    x = 1 / math.sqrt(s)
    for l in range(0, s // 2 + 1):
        lhs = l * (l - 1) / (4 * s * s)
        rhs = math.cos(x) ** (s - 2 * l) * (1 + math.cos(2 * x) ** l) / 2 - math.cos(x) ** s
        check("c", lhs <= rhs + 1e-15, (s, l)); n3 += 1
        if l >= 2: worst = min(worst, rhs / lhs)
print("L2 (c) instances:", n3, " min ratio rhs/lhs (l>=2):", round(worst, 4))

# L5 pair energy identity, bound, equality
n5 = 0
for m in range(1, 5):
    Vm = V(m); N = len(Vm)
    for _ in range(40):
        T = random.sample(Vm, random.randint(0, N))
        w = {y: rng.normal() for y in Vm}
        avg = lambda f: sum(f(y) for y in Vm) / N
        lhs = sum(avg(lambda y: w[y] * h(i, y) * h(j, y)) ** 2 for i in T for j in T if i != j)
        cnt = {u: sum(1 for i in T for j in T if i != j and add(i, j) == u) for u in Vm}
        rhs = sum(cnt[u] * avg(lambda y: w[y] * h(u, y)) ** 2 for u in Vm if not any(u))  if False else sum(cnt[u] * avg(lambda y: w[y] * h(u, y)) ** 2 for u in Vm if any(u))
        check("L5 id", abs(lhs - rhs) < 1e-9)
        mx = max([cnt[u] for u in Vm if any(u)], default=0)
        check("L5 le", lhs <= mx * avg(lambda y: w[y] ** 2) + 1e-9)
        if mx or True:
            us = max([u for u in Vm if any(u)], key=lambda u: cnt[u])
            eq = sum(avg(lambda y: h(us, y) * h(i, y) * h(j, y)) ** 2 for i in T for j in T if i != j)
            check("L5 eq", abs(eq - cnt[us]) < 1e-9 and cnt[us] == mx)
        n5 += 1
print("L5 random T:", n5)

# L4 few_values: sup_t |F - G| >= 1/(2n) for G = normal cdf, random f with <= n values
from math import erf, sqrt
Phi = lambda t: 0.5 * (1 + erf(t / sqrt(2)))
n4 = 0
for m in range(1, 5):
    Vm = V(m)
    for _ in range(60):
        n = random.randint(1, 8)
        vals = rng.normal(size=n)
        f = [vals[random.randrange(n)] for _ in Vm]
        used = len(set(f))
        grid = np.sort(np.concatenate([f, np.linspace(-6, 6, 4001)]))
        F = lambda t: sum(1 for v in f if v <= t) / len(f)
        sup = 0
        for t in grid:
            sup = max(sup, abs(F(t) - Phi(t)), abs(F(t - 1e-12) - Phi(t - 1e-12)))
        check("few_values", sup >= 1 / (2 * used) - 1e-9, (m, n, sup)); n4 += 1
print("L4 few_values random f:", n4)

# L4 equal_weights: value count <= s+1
n6 = 0
for m in range(1, 5):
    Vm = V(m)
    for s in range(1, 7):
        for _ in range(20):
            w = [random.choice(Vm) for _ in range(s)]
            eps = [random.choice((1, -1)) for _ in range(s)]
            vals = {round(sum(eps[k] * h(w[k], y) for k in range(s)) / math.sqrt(s), 12) for y in Vm}
            check("equal_weights", len(vals) <= s + 1); n6 += 1
print("L4 equal_weights:", n6)

print("FAILURES:", fails if fails else "none")
