# Stage 1 packet: sharp energy gap for signs on random cyclic spectra

Packet revision: statements from sharp-gap.md sha256 6a41addeac8af1e3871b5a2073ccea28cba7cecf88a9805747ec7819f3387b01. Proofs withheld.

## Setting

Z_n (all n, composite included), uniform probability, e_j(x) = exp(2πijx/n), mean-normalized Fourier coefficients
f^(j) = E_x f(x) e_{-j}(x). Fix 0 < γ < 1. S is a uniform set of ⌊n^{1−γ}⌋ nonzero frequencies. "W.h.p." means with
probability → 1 as n → ∞, for each fixed γ (no uniformity in γ claimed). Put L = ⌈2/γ⌉.

## Claim G (sharp gap)

There are absolute constants 0 < c ≤ C (the author claims c = 10^{-23}, C = 32 work) such that w.h.p.

    c·γ ≤ min over nonconstant f: Z_n → {±1} of  Σ_{j ∉ S ∪ {0}} |f^(j)|² / Var f  ≤ C·γ.

(The upper bound uses square waves pulled back by a character; for γ > 1/8 the trivial bound 1 is used.)

## Claim M (normal mixture, the claimed new ingredient)

Let R be the set of labels 1 ≤ i < n/2 with i or −i in S (the order-two frequency n/2 is excluded; it is sampled
with probability o(1)). For i ∈ R let h_i = √2 cos(2πix/n + φ_i) with arbitrary phases; these are orthonormal. With
the random R fixed w.h.p. in the following sense: for every sequence (deterministic given R) of

- T ⊆ R with |T| = s → ∞, X = Σ_{i∈T} a_i h_i, real a_i with |a_i| ≤ K/√s (K fixed), ||X||_2 bounded;
- A = a real sum Σ b_i h_i over o(s) labels of R outside T, plus an optional bounded constant, ||A||_2 bounded;

along a subsequence (x uniform in Z_n)

    (A, X) ⇒ (A*, √V · Z),

with Z standard normal independent of (A*, V), 0 ≤ V ≤ 2L·lim||X||_2², E V = lim||X||_2² (no loss of second moment).
V may depend on A*.

## Claim U (energy at large values, no log loss)

W.h.p. in R: for every sequence of real sums Y = Σ_{i∈R} a_i h_i with ||Y||_2 = 1 (any number of terms, any phases)
and each fixed 0 < t ≤ 1,

    limsup_n E[ Y² · 1{|Y| > 4/t} ] ≤ C·√L·t,   C absolute (author: 4√12 < 14).

## Auxiliary claim T (bounded lists; you may test it independently)

For a bounded list of labels in R, pass to a subsequence where each integer relation among them eventually holds or
fails; the limiting joint phases are Haar on a closed subgroup of a torus. Claim: for any real sum Y of those waves,
E Y⁴ ≤ 12·L·||Y||_2⁴ in the limit. (The author derives the rank condition rank(J) ≥ γ|J| for every sublist J from
the random sampling and then uses it.)

## Your task

Find a concrete failure: counterexample, contradiction, quantifier drift, degenerate case, vacuity, wrong dependence
on γ. Suggested probes (not exhaustive):

- Claim G lower bound: sign functions adapted to S after it is drawn, built from additive structure that random sets
  of density n^{−γ} do contain: Schur triples i + j = k (many when γ < 2/3), pairs with a common difference d (many
  when γ < 1/2), short arithmetic progressions (length ~1/γ), sums sgn(Σ_r cos θ_r) of a few waves on a torus T^r.
  Can any of these get omitted energy o(γ)·Var, or cγ with c far below the square-wave constant?
- The torus reduction: on T^r, for frequency sets Λ ⊂ Z^r of size at most r/γ (rank condition on every subset), how
  small can the Fourier tail outside Λ of a nonconstant sign function be? A small numeric optimisation on T^2 or T^3
  is a fair test of whether Θ(γ) is the right order and of the constant.
- Claim U and Claim M: concentrated coefficient profiles, sums over clusters linked by many shared differences,
  highly composite n, small-order frequencies, uniformity over all T and all coefficient vectors.
- Claim T: is 12L plausible? Test with explicit integer frequency configurations satisfying rank(J) ≥ γ|J|.

## Rules

Statements only; you have not been given the proof and must not open sharp-gap.md, stability.md,
fourier-stability.md, compression.md, or anything under audit-* other than your own output folder. Primary-source
literature lookups are allowed. Computation: ~/.venvs/claude/bin/python only (never system python); one core, run
under nice; no matrices above order 25000; give a size estimate before any enumeration. Allocation: about 30 minutes
wall, about 1200 CPU seconds.
