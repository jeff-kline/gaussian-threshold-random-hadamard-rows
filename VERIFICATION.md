# Reproducing the paper

The paper has no computational component: every theorem is proved on paper, and no claim depends on a computer check.

Run `make paper` to rebuild [the PDF](paper/main.pdf) with pdfLaTeX (packages geometry, amsmath, amssymb, amsthm, fancyhdr, xcolor, microtype, hyperref), using three passes and a fixed timestamp. Two builds give identical bytes.

The release manifest gives SHA-256 digests of the tracked files. Run `shasum -a 256 -c MANIFEST.sha256` in an extracted candidate to verify them. [Manifest](MANIFEST.sha256)

## Candidate record

The working notes given to the reviewers and the assembled draft are frozen in [`audit/inputs/`](audit/inputs/) with SHA-256 digests ([inputs](audit/INPUTS-2026-12-16.sha256)). The reading copy `paper/main.pdf` has SHA-256 `b307167c914eb0b6a8c3c2afca1ee0740defa4e8911305fd3325b1588066e888`.
