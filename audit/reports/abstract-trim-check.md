# Abstract trim check (cold, Claude Sonnet 5.5)

Verdict: FIXES NEEDED (minor; no error in the mathematics).

1. Walsh converse, "this condition is also necessary" - documentation / missing hypothesis. Theorem 1 converse: Walsh orders N=2^m, s<=CD, probability -> 1, sup >= c(C). This matches "not of smaller order", but "this condition" has no clear referent and the abstract omits "orders N=2^m". Fix: "For Sylvester--Walsh matrices of order a power of 2, no larger coefficient bound suffices." (or "...the threshold cannot be improved").
2. N^{4/5} example - OK. k~N^{4/5}: D~N^{3/5}, s^{-1/2}=o(N^{-3/10}) iff s/D->inf. Thm 4 range delta=1/5 fine; Paley I gives s->inf (matches main.tex Sec 7 "Comparison"). Minor: each family along its own orders (N=q+1, q=3 mod 4).
3. "characterize ... using only joint moments of order at most four" - gap. Thm 6 is (a)+(b) in probability: G_s->0 iff R_s(S)->0, R_s built from E h_i h_j h_a h_b of the *sampled* rows, equivalence for every s only when k<=N^{1-delta}. Paper says it "gives no formula in terms of the unsampled array". Fix: "...in terms of the fourth moments of the sampled rows".
4. Prop 7.4 - documentation. (i)-(iii) match, but the arrays are rectangular (n>>N) and one of the two is just N independent signs; "nearly linear" (log(N/k)=o(log N)) is undefined in the abstract; failure is at s=r->inf. Fix: "we construct a rectangular array whose moments through order four agree with independent signs, yet fails; independent signs succeed" and gloss "nearly linear, k=N^{1-o(1)}".
5. Thm 2 sentence - OK (min and max E|X_eps|->kappa in probability under sparse regime). 
6. Cyclic sentence - OK but "Fourier approximation problem" undefined; Thm 3 is order gamma for fixed 0<gamma<1, |S|=n^{1-gamma} (stated in Sec 1.3). Acceptable.
7. Lean sentence - SUPPORTED, slightly understated. conditional_converse (deterministic: l disjoint pairs with shift u => distance >= l(l-1)/(8s^2)), cos comparison, coupling_lower, exists_signing; block_far/block_atom/block_matches_indep (moments AND atom/Kolmogorov distance of the block); equal_weights_far (atoms bound, not mentioned). Wording "how pairs ... yield a lower bound" is correctly conditional; the random pair count is on paper (stated). Optional: "the moment and distance computation".
8. Dropped content in Sec 1: k~sqrt N threshold sqrt(loglogN/logN) present (para "Counting nonzero coefficients"); threshold depends only on k,N present; uniform over arrays present (Thm 1 "uniformly in n and the array"); Theorem 3 with fixed gamma present; Paley II present only as "a growing number of such pairs defeats normality (Prop 7.3)" - the condition k/sqrt N->inf appears only in Sec 7 (documentation, optional).
9. README intro = abstract exactly after TeX->Markdown (diffed: identical). README What-is-new and claims table consistent; no stale old-abstract wording. STALE: audit/approved-prose-2026-12-16.md (referenced by ADMISSION.md line 5) records the previous abstract/Lean text; update or note supersession.
10. Reader questions: "Sylvester-Walsh", "Paley matrices of the first kind", "nearly linear" undefined in abstract; "this condition" ambiguous (the threshold condition vs coefficient bound). Fix as in 1 and 4.

## Coordinator dispositions (16 December 2026)

1. Walsh sentence: now "For Sylvester–Walsh matrices, whose orders are powers of 2, no larger coefficient bound suffices." Fixed with author approval.
3. Now "joint moments of order at most four of the sampled rows". Fixed with author approval.
4. Now "of size $N^{1-o(1)}$ ... two rectangular arrays" (the comparison array of independent signs is also rectangular). Fixed with author approval.
7. Lean sentence kept: it understates (the block's atom and Kolmogorov bound are also checked), which is the safe direction.
6, 8. Kept: the cyclic problem is stated in §1.3; the Paley second-kind condition $k/\sqrt N\to\infty$ is in §7 and in the README What is new entry, and the abstract no longer mentions that family.
9. The approval record has the trimmed text appended; a note at its head now says the latest sections are in force.
