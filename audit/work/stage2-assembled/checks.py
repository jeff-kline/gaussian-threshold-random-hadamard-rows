import numpy as np, math
rng=np.random.default_rng(1)
# (a) Lemma 6.1 numeric inequalities
f=lambda x: math.log(2+x)/x
print("log(2+x)/x<=log3 on x>1:", max(f(1+i/100) for i in range(1,100000))<=math.log(3)+1e-12)
print("log2+x/log1+x<=log3/log2 x>=1:", max(math.log(2+x)/math.log(1+x) for x in np.linspace(1,1e4,200001))<=math.log(3)/math.log(2)+1e-12, math.log(3)/math.log(2))
# 8r/mu <= x/(2log(2+x)) ; need log(1+8r/mu)<=4log(2+x)
# (b) Walsh max pair load / D
def D(k,N):
    mu=k*k/N; H=math.log(N); return 1+mu+H/math.log(2+H/mu)
for m in (12,14,16,18,20):
    N=2**m
    for k in (int(N**0.3),int(N**0.5),int(4*N**0.5),int((N*math.log(N))**0.5*2)):
        if k>=N//4: continue
        loads=[]
        for rep in range(5):
            S=rng.choice(N,size=k,replace=False)
            if k*k<=4e7:
                X=np.bitwise_xor.outer(S,S)[np.triu_indices(k,1)]
            else:
                X=np.concatenate([np.bitwise_xor(S[i],S[i+1:]) for i in range(k-1)])
            loads.append(np.bincount(X,minlength=N)[1:].max())
        d=D(k,N); print(f"m={m} k={k} D={d:.2f} minload={min(loads)} min/D={min(loads)/d:.3f} >=D/128:{min(loads)>=d/128}")
# (c) (17) exact finite-s value g(l,s) vs limit, and alpha0
from math import comb
def EabsRad(coefs_counts):
    pass
def g(l,s):
    # E over Rademacher of |s^-1/2 (2A_l + B_{s-2l})| averaged with |s^-1/2 B_{s-2l}|
    nB=s-2*l
    # distribution of A_l (values -l..l step2) and B
    from scipy.stats import binom as _b; pa=_b.pmf(np.arange(l+1),l,0.5); va=2*np.arange(l+1)-l
    pb=_b.pmf(np.arange(nB+1),nB,0.5); vb=2*np.arange(nB+1)-nB
    tot=np.abs(2*va[:,None]+vb[None,:]); e1=(pa[:,None]*pb[None,:]*tot).sum()/math.sqrt(s)
    e2=(pb*np.abs(vb)).sum()/math.sqrt(s)
    return (e1+e2)/2
k0=math.sqrt(2/math.pi)
for s,a in [(200,0.5),(200,0.1),(800,0.1),(2000,0.02),(4000,0.02)]:
    l=int(a*s); lim=k0*(math.sqrt(1-2*l/s)+math.sqrt(1+2*l/s))/2
    print(f"s={s} l={l} g={g(l,s):.5f} limit={lim:.5f} kappa={k0:.5f}")
# (d) section 10 constants
v0,a0,b1,eta,d0=1e-10,1e-12,1e-16,1e-3,1e-22
print(420*math.sqrt(v0)<1/32, 4*(d0+b1)+12*a0**2<a0, 1280*42*math.sqrt(b1)<0.5, 64*d0<eta*b1/2, (1-eta)*b1/100>d0+eta*b1, 12*math.sqrt(12), d0/3>=1e-23)
# square wave ratio <= 4/b0 check for small gamma
for gam in (1/8,1/9,1/20,1/100):
    b0=int(1/(4*gam)); 
    for q in (4*b0+1,4*b0+2,10*b0+3):
        w=np.array([1]*(q//2)+[-1]*(q-q//2),float); c=np.fft.fft(w)/q; e=np.abs(c)**2
        ls=np.arange(q); ls=np.where(ls>q/2,ls-q,ls)
        kept=(np.abs(ls)%2==1)&(np.abs(ls)<=2*b0-1)
        omit=e[(ls!=0)&~kept].sum(); var=1-e[0]
        print(f"gamma={gam:.4f} b0={b0} q={q} ratio={omit/var:.4f} 4/b0={4/b0:.4f} 32g={32*gam:.4f}")
