# Theorem 6 / Proposition 7.4 claims-consistency check (Claude Sonnet 5.5, cold, read-only)

Verdict: PASS with three optional documentation fixes. No error or missing hypothesis in the theorem-level claims.

Verified (SUPPORTED): numbering (aux: Theorem 6 = thm:criterion, Prop 7.4 = prop:moments, Section 7.4, Lemma 7.1, Prop 7.3, Lemma 6.1; Sections 8-11 prove Theorem 3); "five results" matches the five named; no stale "four results"/"Theorems 1-4" in reader text; Theorem 6 (a) k=o(N); (b) log(N/s)=O(log(N/k)); k<=N^{1-delta} gives every s; atom 2/3-2/(3t^2); Kolmogorov 1/3-1/(3t^2); rectangular caveat in paper; novelty labels consistent across abstract/README/section 7.4/ADMISSION/log s.15; Lean claims (probability law, moments <=4 via `mean`, rows and pair products orthonormal, atom, blockCdf/Phi bound, t=4,r=6 `block_nonvacuity`) all SUPPORTED; on-paper lists complete; no process words in intros/What is new; no README math pitfalls found.

Findings:
1. gap (documentation): "nearly linear" is undefined in the abstract, Sec 1 opening (line 64), roadmap and README What is new. The paper defines it only after Theorem 6 as log(N/k)=o(log N). Suggest "nearly linear (log(N/k)=o(log N))" at first use in Sec 1 and README.
2. gap (scope): abstract "no condition on four rows at a time can decide this", Sec 1 line 64 and README "the converse fails" do not say the examples are rectangular arrays (n >> N) and that square/Paley arrays are open (paper says so after Prop 7.4 and in open questions). Prop 7.4(iii) supports the claim as "there exist arrays with identical moments of order <=4 on which G_s behaves differently". Suggest "for general (rectangular) arrays" / "can fail" in README; abstract "in general" optional.
3. documentation: README What is new uses t in "2/3-2/(3t^2)" and r without defining them. Suggest "for every even t>=4 not divisible by 3, a block of r=(t^2+2)/3 rows", or state the fraction as "at least 5/8".
Optional: abstract sentence omits "in probability"; acceptable because paragraph 2 sets that convention, but "with high probability" could be added.

## Coordinator dispositions (16 December 2026)

1. "nearly linear" undefined: now "of size $N^{1-o(1)}$" in the abstract and README introduction and "$\log(N/k)=o(\log N)$" in the introduction opening and README What is new. Fixed with author approval.
2. Rectangular scope: the abstract says "rectangular examples show", the introduction names the rectangular arrays, the README entry says "can fail" and that square arrays and Paley matrices remain open. Fixed with author approval.
3. $t$ and $r$ undefined in the README: defined. Fixed with author approval.
