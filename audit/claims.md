# Claims-consistency audit

Date: 2026-12-16. Auditor: cold claims-consistency pass (read-only except this file).

## Files read (SHA-256 via `shasum -a 256`)

| File | SHA-256 |
|---|---|
| paper/main.tex | d513df440742934fd8e7d20fe1b678c8d41203c3ab1f14f489fa885c6abee95e |
| README.md | e363fe7009b47f9040f6154bf0a62efd0119ecda55115b164a9ea5bf155436c4 |
| CITATION.cff | 59a9dc9d34bed0ed100c19faeb07f11444735b8d67b4424cc5f0e7dfed9e7bbd |
| ADMISSION.md | 167bde23edb48e65924282bffda26361d0b22d8524275d12b4e2a96a2daee2ba |
| VERIFICATION.md | 19e79728954d8e6e5847e33c41142c587f527b7092b725ca8005405fe3630296 |
| CORRECTIONS.md | 8c9a8d51d0ce7d4b83cb2ab28f8e2e5ccac7adcfff05be5dcda76dcc469f6626 |
| audit/approved-prose-2026-12-16.md | bb5e31ddd53da867ba839053416d4b8a992b54fa188bdea4193acb47b5110ee6 |
| LICENSE | 3972dc9744f6499f0f9b2dbf76696f2ae7ad8af9b23dde66d6af86c9dfb36986 |
| audit/P1-SEARCH-LOG.md (existence, structure, closing sections) | 9246a2e6c2b941eb2a62ca0493086d323a80412195ca33df5f32775d4a5093a9 |

paper/main.pdf was not read (source only).

## 1. Abstract and README introduction versus approved text: PASS

Method: extracted the abstract from main.tex (with `\eps` mapped to `\varepsilon` and `--` to an en dash), and the approved abstract and README introduction from the approved file; `diff`.

- Paper abstract: identical to the approved abstract word for word. The only differences are blank lines and the display formula (TeX `\[ \]` in the paper, `$$` in the approved file).
- README introduction (from "Take $N$..." to "...a mixture of normal laws."): identical to the approved README introduction after removing the Bobkov hyperlink (README links the Annals DOI; the approved file links the author's PDF). The formula is in a ```math block as approved. No other difference.

## 2. Scope and hypotheses across surfaces: no errors; 3 sharpenings

Checked abstract, Section 1 intro, Theorems 1-3, Section 6, README "What is new", ADMISSION.md. The following are consistent everywhere they appear: k to infinity and k = o(N) (abstract, (setup), Theorem 2 text, README bullets 1-2); s/D to infinity for the positive result; the converse only for Sylvester-Walsh orders 2^m with s <= CD; the positive-density failure only for Walsh orders 4^m; Theorem 3 cyclic only (paper and README both give the F_3^m contrast, gamma < 1/2 versus gamma > 1/2); fixed gamma; no rate (stated in paper after Theorem 1, Section 11, README bullet 1, and the approved-prose header). "Variance one" is not claimed anywhere (the paper says second moment one and imposes no condition on row means). The abstract does not claim anything about the Gale-Berlekamp maximum; the paper and README state the game value only as n sqrt(s) E|X| for column switches.

1. (sharpening) README "What is new", Theorem 1 and 3 bullets, and the paper abstract: "row length" and "n" are never defined in the README (N is the number of rows). The README bullet "uniformly in the array and the row length" and the Brown-Spencer sentence "n sqrt k times the mean absolute value" use n without defining it. Fix: say "row length $n$" at first use in the Theorem 1 bullet.
2. (sharpening) Abstract and README intro say "For Sylvester-Walsh matrices this fails..." without "of order $2^m$", and "in the sparse regime" is implied. Theorem 1 states orders 2^m, and the intro says the necessity is "along these orders". The approved text is fixed, but README "What is new" does carry the qualifier, so no overclaim results. Optional: no change.
3. (sharpening) README bullet 2: "Equivalently, every signed sum of the sample is approximated by a $\pm1$ signal with the same error as a normal variable would be" rests on identity (approx), min E(X-f)^2 = 2 - 2E|X|, with uncentered signs f. Correct, but cite "by the identity in Section 1.2" or drop "Equivalently" (it is a consequence, not the same statement).

Further scope check on ADMISSION.md:

4. (documentation) ADMISSION.md "Scope" says the "mixture extension" is not part of this release and remains unaudited or outside the question. The paper nonetheless contains and proves two mixture statements: the proposition of Section 4.2 (, "What survives without the sign assumption", bounded orthonormal systems, announced in Section 1.4) and the proposition of Section 8 (, cyclic conditional mixture, used for Theorem 3). The second is a lemma for Theorem 3; the first is not used for Theorems 1-3 as far as the text shows. Fix: either state in ADMISSION that proposition in Section 4.2 is auxiliary and was audited only as part of the paper, or mark it in the paper as a side result outside the audited claims. Do not leave "unaudited" next to a proved proposition in the paper.
5. (documentation) ADMISSION.md row P1 says "A logged search of the assembled paper's claims is pending", but audit/P1-SEARCH-LOG.md exists (241 lines, queries dated 2026-12-16, sections 0-10 and a scope statement) and README links it. Fix: link the log from ADMISSION P1 and update the status text to what the log supports (search done, verdict pending) or remove the link from README until the gate is closed.

## 3. Credit

Consistent with paper Section 1.5: Bobkov (Theorems 1.1-1.2, equal weights, centering and third-moment conditions), Bobkov-Goetze 2004, Bobkov-Chistyakov-Goetze (average over directions; second paper's covariance block has the same nonzero eigenvalues as the Section 3 operator), Bourgain / Burstein-Iosevich-Krause / Talagrand / Guedon-Mendelson-Pajor-Tomczak-Jaegermann, Brown-Spencer, Fishburn-Sloane, Banica, Bobkov-Goetze 2007, Bazarova-Berkes-Raseta, and Kline's three papers. Kline's papers are cited in third person with the Zenodo DOIs 10.5281/zenodo.25221567, 25263931 and 25257488; these match paper references K1, K2, K3 and the order a, b, c. The "not new" paragraph in README credits tools that the paper cites (Gonnet and Raab-Steger [Go,RS]; Ahlswede-Winter and Tropp [AW,Tr] with Gross-Nesme [GN]; Barthe and Forster [Br,Fo]; Stein and Tikhomirov [St,Ti]; Rothaus [Ro]; Brown-Spencer [BS]). The prior-work record exists at audit/P1-SEARCH-LOG.md and is linked from README "What is new". Novelty is bounded to "the sources we searched".

6. (gap) P1 log section 9 lists as "not accessible" or "not fetched": Gaposhkin 1966, Morgenthaler 1955, Bourgain 1989, Talagrand 1998, Fishburn-Sloane (title only), Raab-Steger and Gonnet, Bobkov-Goetze 2004 (abstract only). Yet paper Section 1.5 states what Morgenthaler and Gaposhkin "already" allow ("whole arrays of weights on a suitably extracted subsystem", with a pinpoint "[Ga, 1.5]"), gives a pinpoint "[Bou, Theorem 1]" and "[RS, Theorem 1]", and README says the same about Morgenthaler and Gaposhkin. These are statements about sources the search did not read. Fix: either obtain the sources or phrase them as "as described in [BG2007]/[BIK1]" (the log says Bourgain was taken from BIK1, Berkes from BG 2007 and BBR), and drop theorem pinpoints that were not verified. README should also carry one sentence that the prior-work record lists the sources not obtained.
7. (sharpening) README "What is new", first paragraph, omits Morgenthaler and Gaposhkin even though paper Section 1.5 says their subsequence theory already admits arrays of weights on extracted subsystems; the claim "None of these results controls the worst weighting chosen after the sample is seen, on a uniform random sample of prescribed size" is bounded correctly, but the list of "Before this paper" results should include them for parity with the paper (they are in "Earlier work").
8. (sharpening) README says Bazarova, Berkes and Raseta "extended" the Bobkov-Goetze result. Paper 1.5 says only that they "chose one independent uniform integer from each of disjoint blocks of a fixed length" and proved a mixed normal limit for centered sine sums. "Extended" is an inference not stated in the paper; use the paper's wording.
9. (sharpening) README "What is new", device bullet: "A union bound over descriptions, as in the update-history counting of Burstein, Iosevich and Krause" can read as the device being theirs. Paper 1.4 says they "also record random selections by short histories and take a union bound over all histories; here the described object is an estimate of a characteristic function." Align the README to the paper's "also record" wording and the distinction.
10. (documentation) README "Earlier work" omits Alon-Spencer (unbalancing argument for the random-sign lower bound), Orrick, and the Hoeffding/Lindeberg/McDiarmid items; the paper credits them. README "not new" mentions "the value $\sqrt{2/\pi}$ ... classical" without the Alon-Spencer credit the paper gives. Add Alon-Spencer to match Section 1.5.

No sentence found that presents someone else's step as the author's.

## 4. Process-history words in reader-facing prose

- paper/main.tex line 11: running head "Draft". Line 38: "Release candidate draft" in the date block. (documentation) Appropriate for a candidate, but the frozen 1.0.0 PDF should drop both.
- README line 5: "Local release candidate draft ... no tag, archive or DOI yet"; "the working notes from which the paper was assembled" (process history; remove after tagging). "process-separated AI reviews" (line 5 and line 48) is process vocabulary but disclosed on purpose; keep only if the author wants the disclosure (the paper's Role of AI uses the same phrase, so they are consistent).
- README line 30: link text "prior-work record" and line 48 "Audit ledger" ("audit" word; link label names a directory file audit/ledger.md). Acceptable as a link label.
- README line 28: "note that" is a verb, not working notes. No "agent", "lane", "coordinator" found in README or main.tex ("lane" and "agent" absent; "draft" appears only in the two header places above).
- ADMISSION.md and VERIFICATION.md contain "working notes", "source notes", "draft" by design.

11. (documentation) Fix: before tagging, remove "Draft" from the paper head and date line, and the "working notes" clause and "Local release candidate draft" from README status; rebuild paper/main.pdf and update the SHA in VERIFICATION.md ("PENDING").

## 5. Title, author, date, version, license: PASS

- (Superseded later on 16 December 2026: the title is now "Uniform Gaussian approximation for weighted sums of random Hadamard rows"; the new title, abstract and introduction had their own cold check, recorded in the ledger.) Title "When are weighted sums of random Hadamard rows Gaussian?" was identical in main.tex (\title, pdftitle, left header), README H1, CITATION.cff and ADMISSION.md.
- Author "Jeffery Kline" in all four. Date: paper "December 16, 2026", README and ADMISSION 16 December 2026 (format differs only). Version 1.0.0 in README, CITATION.cff, CORRECTIONS.md.
- License: CITATION.cff and README say GPL-3.0-only; LICENSE begins "GNU GENERAL PUBLIC LICENSE Version 3, 29 June 2007". Note: the file is the GPL v3 text; "-only" is expressed in README/CFF, not in a header, which is fine.
12. (documentation) CITATION.cff has no `date-released`, no `doi`/`identifiers` and no `abstract`, and lacks `url`. Add `date-released` when the tag exists and the version DOI afterward; the keywords list is fine. The type is "software" for a paper-plus-repository release; acceptable but consider `preferred-citation` with the paper title once the DOI exists.

## 6. README math: PASS

- No formula in backticks (the only backtick span is `make paper`, a command; the one fenced block is ```math).
- No Unicode pseudo-notation in inline math (only en dashes in names and the minus-free text).
- No `\,`, `\;`, `\!`, `\:` and no `\{`/`\}` inside README math spans.
- Scanned every `$...$` span: no letter or digit directly after a closing `$`.
- Absolute-value bars use `\lvert ... \rvert` (fine in GitHub math).

## 7. Internal references: PASS (one sharpening)

Section order in main.tex: 1 Introduction (1.1 threshold, 1.2 signed, 1.3 cyclic, 1.4 how proofs fit, 1.5 earlier work), 2 Three tools, 3 How often can products repeat, 4 Gaussian limits on one coefficient scale, 5 From one scale to arbitrary weights, 6 Two ways the Walsh system can defeat normality, 7 Random cyclic frequencies, 8 A conditional normal mixture for cyclic sums, 9 Energy at large values, 10 Where a binary approximation must lose energy, 11 Open questions, then the unnumbered Role of AI. README references agree: Section 2 tools, Section 3 operator, Sections 4-5 prove Theorem 1, Section 6 Walsh examples, Sections 7-10 prove Theorem 3, "groupings of frequencies and a torus estimate (Sections 7-9)". The README "Paper and verification" table rows match Theorems 1-3 and the Walsh/F_3 examples.

13. (documentation) README and VERIFICATION state "The paper has no computational component; no theorem depends on a computer check", while paper Section 11 reports "small experiments, using local search" on Walsh, Paley and random rows, and Role of AI mentions "numerical checks". The experiments are labeled heuristic, so no claim depends on them, but they are not reproducible from the repository. Fix: say in VERIFICATION.md that the Section 11 observation is unreproduced heuristic evidence, or ship the script, or delete the experiment sentence from Section 11.

## Pending change: abstract sentence on the Walsh converse

Proposed: "...stays a fixed distance from normal. When $s$ is large, the reason is that the sample contains many pairs of rows with the same product." replacing "...stays a fixed distance from normal, because the sample then contains many pairs of rows with the same product."

Verdict: accurate, and more accurate than the current sentence. Evidence against Theorem 1 and Section 6.

- Theorem 1's converse covers every s <= C D with fixed C, including bounded s (when D is bounded, which happens for k <= N^{1/2-c}). Section 6.2 proves the pair mechanism only for s -> infinity and s <= CD: it takes l = min(floor(s/2), max L_u) pairs, with l/s bounded below by min(1/2, 1/(128C)) via Lemma 6.1 (max L_u >= D/128), and uses a triangular-array central limit theorem (limit (sqrt(1-2a)+sqrt(1+2a))/2 times kappa < kappa).
- For bounded s the final paragraph of Section 6.2 uses a different argument: there are at most s_0(C)+1 possible values of an equal-magnitude signing, so the column law is discrete with boundedly many atoms and has a fixed W_2 distance from the normal law. Pairs play no role there.
- Hence the current sentence ("because the sample then contains many pairs") is false as a causal explanation for bounded s, and the proposed one restricts the pair explanation to large s, which is what Section 6.2 proves. "Many pairs" is justified when s is large: l >= min(s/2, D/128) with s <= CD gives l proportional to s -> infinity.
- Also true and unchanged: "some signed sum of $s$ chosen rows with equal weights" matches the theorem (exactly s nonzero entries each plus or minus s^{-1/2}); each pair shares a sign, which the sentence leaves implicit.

Optional wording that also covers small s: "...stays a fixed distance from normal: for bounded $s$ the sum takes boundedly many values, and when $s$ is large the sample contains many pairs of rows with the same product." This lengthens the abstract; the author's proposal is sufficient. The same edit must be made in README intro, the approved-prose file, and nowhere else (the paper's introduction sentence at the start of Section 1 describes the pair mechanism without claiming it is the only cause; no change needed).

## Summary of findings

Errors: none. Gaps: 6 (claims about unread sources). Missing hypotheses: none. Sharpenings: 2 (partly optional), 3, 7, 8, 9. Documentation: 4, 5, 10, 11, 12, 13. Checks 1, 5, 6, 7 pass; 2 passes with sharpenings; check 3 has one gap.
