# Prose pass and typesetting: change log

16 December 2026. Source: `audit/inputs/manuscript-draft-2026-12-16.md`. Output: `paper/main.tex`, `paper/main.pdf`. Title and abstract: `audit/approved-prose-2026-12-16.md`, used word for word. The only edits to the abstract are LaTeX conversions: `$$…$$` became `\[…\]`, `\varepsilon` became `\eps`, and the en-dash in Sylvester--Walsh.

## Typesetting

- The preamble, title block, header and footer, theorem environments and bibliography style are copied from `prescribed-maximal-hadamard-sizes_release/paper/main.tex`. Changes: pdftitle and header title; header right "Draft"; `\date{December 16, 2026\\[3pt]\small Release candidate draft}`. Fonts are the TeX defaults (no lmodern, no T1).
- One change from the predecessor's preamble. There, lemmas and propositions share the single theorem counter. Here `lemma` is numbered within sections, and `proposition` shares its counter. This keeps the draft's numbers: Theorems 1–3, Lemmas 2.1–2.4, 3.1, 4.1, Proposition 4.2, Lemma 6.1, 7.1, Proposition 8.1, Lemma 9.1, Proposition 9.2. Equations are numbered (1)–(26) as in the draft, with `\label`/`\eqref`.
- New macros: `\E`, `\PP`, `\Law`, `\Nor`, `\ii` for `\mathbb E`, `\mathbb P`, `\mathcal L`, `\mathcal N`, `\mathrm i`.
- The bibliography keeps the draft's keys (`\bibitem{BS}` and so on) and its order. Following the predecessor style, labels print as numbers, so [BS] prints as [15]. All 35 entries are cited, and every citation locator is kept, e.g. `\cite[Theorems~1.1--1.2]{Bo}` and `\cite[$\S$1.5]{Ga}`.
- The section sign is set as `$\S$`. In text mode `\S` pulled the bitmap TS1 font and produced a Type 3 font.

## Section 1 (Introduction): rewritten

- The draft title "What can be chosen after sampling?" became "Introduction". The new section opens with the concrete question: random ±1 rows, Bobkov's typical-subset normality [Bo, Theorems 1.1–1.2] with his conditions, and what an adversary who sees the sample can change. Next comes the draft's Walsh pair example, then the reason for bounding the largest coefficient. A roadmap paragraph lists the results in the abstract's order: threshold, signed sums of the full sample, cyclic gap, prediction device.
- §1.1. A punchline paragraph now precedes the setup. The setup and Theorem 1 are verbatim. W_2 is glossed as "the smallest value of (E(U−V)^2)^{1/2} over pairs (U,V) with the two given laws", and the draft's "infimum" wording is kept. Added: E X_a^2 = ‖a‖^2 = 1 = E Z^2, so for these sums W_2 convergence is convergence in distribution with matching second moments. I wrote **"second moment"** where the brief said "variance one". The rows need not be centered (the draft says "We impose no condition on the row means"), so Var X_a can be below one. The sentences "gives a scale, not a limiting value … at a fixed ratio s/D" and "gives no rate of convergence" are kept. Added the balls-into-bins sentence from the approved abstract, citing [Go, RS], the draft's own §6.1 citations for this analogy. The three-regimes paragraph is kept. To the ⌈log N⌉ example I added "and the sum stays nearly normal". This is the consequence the draft implies (s/D ≍ log log N → ∞).
- §1.2 is now built around signed sums; see the list of mathematical-text changes below. Identity (4) is kept and its justification restated. The game gets one sentence citing [BS]. The FS, AS and Banica material moved to §1.5. The paragraph explaining how Theorem 2 follows from (2) is kept, as is the paragraph comparing with iid entries (McDiarmid), now worded in terms of E|X|.
- §1.3 is unchanged except: "Here is the link to signed sums"; "In (4) the approximating signs are uncentered" (was "In (3) the inner optimization …"); and a new paragraph after Theorem 3 saying the result is for cyclic groups only (pointing to §10.4), the constants are absolute, the order γ is sharp, and the leading constant is open.
- §1.4. Added an opening sentence: the weights are chosen after the sample from at least 2^k sign patterns, so per-choice bounds do not suffice. The prediction-device paragraph is reworded to match the abstract, with the same steps as the draft. The outline paragraph is kept. New paragraph **What can be reused**. It covers Lemma 2.2 (inputs: inclusion bound and the count of lists; output: b′m and (6); restriction: lists fixed before sampling), Lemma 2.3 (input: (7) and O(m^{-1/2}) coefficients in bounded clusters; output: (8)), Lemma 2.4 (blocks and approximants; output (11); restriction O(1+ℓ) blocks, ε(1+ℓ)^2 = o(1)) and Lemma 3.1 (any real orthonormal system bounded by K, uniform k-subset; output ‖M_S‖ ≤ 32K^2D and (12)). It names Theorem 3 (§§7–10) as the second use, with Lemma 7.1 replacing Lemma 3.1.
- §1.5 is now titled "Earlier work and credit", after the predecessor. Its content and citations are kept, with one achievement per sentence and past tense for earlier results. The Gale–Berlekamp definition, BS, FS, AS (unbalancing) and Banica now sit in its "Switching" paragraph. The partial-Hadamard paragraph now reads "Kline [K1, K2, K3] constructed … and determined when they can be maximal" (draft: "The author's earlier work … concerns constructing … and determining"). "Led to the use of short descriptions" became "motivates the short descriptions used here".

## Sections 2–11: plain-prose pass

The changes are light. The draft already used short sentences.

- §2: "A subscript distinguishes randomness …" became "A subscript marks expectation over the sample or over auxiliary coins". "Dependence on fixed parameters is allowed" became "It may depend on fixed parameters". The predictor sentence became "Then Y predicts v in the precise sense that E_I Y = v". "We will recognize the limit" became "We recognize the limit".
- §3: two sentences about the Walsh diagonal operator were merged.
- §4: "permits" became "allows", and "This is needed when" became "We need this when". The run-in question headings in the proof of Lemma 4.1 are kept, set in italics.
- §5: "any fixed initial number have" became "any fixed initial number of blocks have". "or one could contradict" became "otherwise one could contradict".
- §6.2, §6.3: score wording replaced (listed below).
- §7: "Return to Theorem 3 and fix γ for the remainder" became "We now return … for the rest". "To see this," was added before "fix the free variables" (finite relations). In the seed argument, the draft's ungrammatical "To see this, the expected number …" became "Indeed the expected number …".
- §8: "Adding the two cancels" became "Their sum cancels". "enough eventually" became "which is eventually enough".
- §10.4: "has consequences even for the order of the gap" became "affects even the order of the gap".
- §11 is renamed "Open questions" and given four run-in items: (a) a rate of convergence; (b) whether positive-density failure holds for Paley or generic arrays; (c) whether non-Walsh arrays such as Paley have a weaker threshold (the draft's first question, with its product-operator and exact-equality remarks); (d) the constant in Theorem 3 (the draft's third question, verbatim content). The draft's second question ("no rate at vanishing density"; "bent signing gives only a lower bound on the maximum") is split between (a) and (b).
- The heuristic in (a): "Small experiments, using local search over the signs on Walsh, Paley and random orthogonal rows of length at most 8192, suggest that the excess of the maximum over √(2/π) is of order √(k/N). This is a heuristic observation only." Source: `audit/reports/switching/stage1-initial.md`, suspicions 2 and 4 ("observed excess about 0.14 sqrt(k/N) … the same for Walsh, Paley and generic rows"), and `stage2-proof-audit.md` item 4 ("n ≤ 8192"). Those numerics are local-search lower bounds on the maximum. I did not run them.
- Role of AI is replaced with the prescribed text, with "the computer verification" changed to "numerical checks". The paper has no computer verification; the review log says "It has no computational hypothesis". As instructed, the rest of the text is unchanged. **Concern:** the prescribed text still says the reviews "checked the proofs and certificates". This paper has no certificates.
- Process words: "Private first draft", "This assembled draft awaits review" and "earlier versions" are gone. A grep of main.tex finds "draft" only in the required header and date line, and "Note" only in the [GN] title and "Lecture Notes". There is no "audit", "agent", "lane" or "coordinator".

## Every place where mathematical text changed

All of these come from the Theorem 2 reframing. Each uses the draft's identity (3), G(T,ε) = n√s E|X_{T,ε}|, so each statement is equivalent to the draft's.

1. **Equation (3).** The draft's (3) was `G(T,ε)=max_η Σ ε_i h_i(j) η_j = n√s E|X|, X = s^{-1/2} Σ_{i∈T} ε_i h_i`. The new (3) defines `X_{T,ε} = s^{-1/2} Σ_{i∈T} ε_i h_i` and `X_ε = X_{S,ε} = k^{-1/2} Σ_{i∈S} ε_i h_i`. The max-over-η identity is now a prose sentence: "n√s E|X_{T,ε}| is the best total that column switches can reach in the Gale–Berlekamp switching game of Brown and Spencer [BS] … since each column can take the sign of its sum."
2. **Equation (4)** keeps the same formula. The justification changed from "Equivalently" (that is, from (3)) to "Each of these sums X has E X^2 = 1, and the best ±1 function takes the sign of X at each column".
3. **Theorem 2**, now titled "Signed sums" (was "switching"):
   - `min_ε G(S,ε)/(n√k) → κ` and `max_ε G(S,ε)/(n√k) → κ` became `min_ε E|X_ε| → κ` and `max_ε E|X_ε| → κ`.
   - `G(T,ε)/(n√s) → κ uniformly over all T,ε as above` became `E|X_{T,ε}| → κ uniformly over all T ⊆ S of size s and all ε ∈ {−1,1}^T`. The draft's "as above" meant T ⊆ S of size s with given row signs.
   - "some choice has normalized score at most κ − c_1(C)" became "some choice of T,ε has E|X_{T,ε}| ≤ κ − c_1(C)".
   - "a signing of the entire sample has normalized score converging in probability to" became "a signing ε of the entire sample has E|X_ε| converging in probability to". The limit E|√λ + √(1−λ) Z| > κ is unchanged, as are "with high probability", "in probability", "orders 2^m", "orders 4^m" and λ ∈ (0,1].
4. **§1.2 paragraph after Theorem 2.** "Independent random row signs give mean normalized score κ+o(1) on any rectangle as s→∞" became "For independent uniform random signs ε, the average of E|X_{T,ε}| over ε is κ+o(1) on any array of s sign rows as s→∞". Here "rectangle" is read as an s-row sign array.
5. **§1.2 iid comparison.** "changes the normalized score by at most 2/(n√k)" became "changes E|X_ε| by at most 2/(n√k)". "obtains the same leading scores" became "obtains the same limits".
6. **§1.3.** "In (3) the inner optimization is over uncentered signs" became "In (4) the approximating signs are uncentered".
7. **§1.5 Switching.** "the column switches are optimized" became "in the language of the game the column switches are optimized, by (4)".
8. **§6.2.** "proving the small-score assertion in Theorem 2" became "proving the assertion of Theorem 2 that some E|X_{T,ε}| is at most κ − c_1(C)".
9. **§6.3.** The heading "A large score at positive density" became "A large absolute mean at positive density". "a lower bound on the optimized value at positive density" became "a lower bound on max_ε E|X_ε| at positive density".
10. **§11.** "How quickly do the best and worst row signings approach the same score?" became "How quickly do min_ε E|X_ε| and max_ε E|X_ε| approach κ when k/N → 0?"

Other changes to text that touches mathematics. These are additions, not changes to existing statements:

- §1.1: "E X_a^2 = ‖a‖^2 = 1 = E Z^2, so … convergence in W_2 is convergence in distribution with matching second moments."
- §1.1: the balls-into-bins sentence, from the approved abstract.
- §1.1: "and the sum stays nearly normal" in the ⌈log N⌉ example.
- §1.4: the 2^k sentence, and the "What can be reused" paragraph, which restates lemma hypotheses.
- §11: the heuristic numerics.

No other formula, constant, inequality direction, quantifier, order of limits, hypothesis, citation or proof step was changed. **Mechanical check:** a script extracted all 1119 math segments of the draft body (§1 to the end of §11), normalized the new macros and searched main.tex for each. All are present verbatim except the three G-formulas removed by items 1 and 3 and the `\square` marks, which are now proof QED symbols. Script: `<scratch>/mathcheck.py` (scratch, not part of the release).

## Ambiguities preserved, not resolved

- Theorem 2: "a signing ε of the entire sample" means the bent signing of §6.3, which is a specific signing, not every signing. The wording is kept.
- (17) writes E_ε E|X| with an unsubscripted X, meaning X_{T,ε} for the constructed T. Kept.
- §2.3, §5 and §9.2 use D_i for increments, which collides with the threshold D of (1). Kept, since renaming would change symbols.
- §1.2: "on any rectangle" is rendered as "on any array of s sign rows". The CLT argument needs neither orthogonality nor a bound on n, so this reading looks right. Please confirm.
- §6.3: "flip each column by its full sum sign" (the sum over all n rows of the bent-signed matrix). Kept verbatim.
- Theorem 1: "uniformly in n and the array" and "One may take exactly s nonzero entries" are kept verbatim.
- §1.5: Bobkov's conditions are written "centered … a third moment bound and a law of large numbers for the squares", as in the draft. The approved-prose file lists confirming this phrasing against [Bo] as an open check.

## Build, fonts, text layer

- `pdflatex -halt-on-error -interaction=batchmode -output-directory=build paper/main.tex`, run three times in the scratch copy `<scratch>/gsbuild`. All runs exited 0. `build/main.pdf` was copied to `paper/main.pdf`.
- Log: 0 LaTeX warnings, 0 undefined references or citations, 0 overfull boxes. Four underfull `\hbox` warnings, all in the bibliography (lines with long links): K1 (badness 10000), K2 (1043), K3 (2293), Rothaus (1755). They are cosmetic and left as is.
- 25 pages. `pdfinfo` title: "When are weighted sums of random Hadamard rows Gaussian?"
- `pdffonts paper/main.pdf`: all Type 1 (CM and AMS). No Type 3 after the `$\S$` fix.
- `pdftotext paper/main.pdf -`: "Jeffery Kline" extracts correctly, and so does "difference" (e.g. "root mean square difference"; 8 occurrences of "difference" or more).
- The page 1 title block was rendered at 80 dpi and inspected: title over two lines, author, date, "Release candidate draft", abstract. Page 3 (Theorem 2) was also inspected.
- SHA-256 at hand-off: main.tex `9e290eff5208d9b0c5a208c977896f8763db59b37f56245d19c26740f811d6c2`, main.pdf `53ad98e6143b6f7062c39ce9edbb453f8d2e852b2a650c03b804846d61b261d0`. The PDF embeds build metadata, so its hash identifies only this copy.
