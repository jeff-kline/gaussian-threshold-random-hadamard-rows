# Reproducing the paper

The paper has no computational component: every theorem is proved on paper, and no claim depends on a computer check.

Run `make paper` to rebuild [the PDF](paper/main.pdf) with pdfLaTeX (packages geometry, amsmath, amssymb, amsthm, fancyhdr, xcolor, microtype, hyperref), using three passes and a fixed timestamp. Two builds give identical bytes.

The release manifest gives SHA-256 digests of the tracked files. Run `shasum -a 256 -c MANIFEST.sha256` in an extracted candidate to verify them. [Manifest](MANIFEST.sha256)

## Lean formalization

`make lean` builds `lean/` (Lean 4 v4.36.0, Mathlib v4.36.0 at revision fc4f59e5 as pinned in `lean/lake-manifest.json`) and prints the axioms of each pinned theorem. On the `lean` branch, GitHub Actions run 49906480734 (commit 859f0bd) built it with no placeholders; every pinned theorem depends only on `propext`, `Classical.choice` and `Quot.sound`. On `main`, GitHub Actions run 49920968149 (commit 7585bc0, 16 December 2026) built it with the same result: no placeholders, and all 23 pinned theorems depend only on `propext`, `Classical.choice` and `Quot.sound`. After Lean round 2 (moment matching), run 49932433126 on `main` (commit 146a18b) built it with no placeholders; all 32 audited declarations depend only on these three axioms. Round 2 on the `lean` branch: run 49928966598. After the history rewrite, run 49939960330 on `main` of the recreated repository (commit c4b3267) built it with no placeholders; all 32 declarations depend only on these three axioms. The statement-fidelity audit is [audit/reports/lean-statement-fidelity.md](audit/reports/lean-statement-fidelity.md) and the prose check is [audit/lean-prose-check.md](audit/lean-prose-check.md).

The commit identifiers above refer to the history before the rewrite of 16 December 2026 (see `audit/ledger.md`); the tracked content they built is unchanged apart from five redacted lines in audit reports.

## Candidate record

The working notes given to the reviewers and the assembled draft are frozen in [`audit/inputs/`](audit/inputs/) with SHA-256 digests ([inputs](audit/INPUTS-2026-12-16.sha256)). The reading copy `paper/main.pdf` has SHA-256 `6212a17c9d15e04ffeba7aec5c2c8374532fa6f1f5c6b0773c1c5d1da5623df1`.
