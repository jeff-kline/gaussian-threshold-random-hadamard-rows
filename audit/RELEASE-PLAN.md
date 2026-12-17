# Release plan

Paper: *Uniform Gaussian approximation for weighted sums of random Hadamard rows* (title approved by the author later on 16 December 2026, replacing *When are weighted sums of random Hadamard rows Gaussian?*, chosen earlier that day "for now"). Slug: `gaussian-threshold-random-hadamard-rows` (chosen by the author 16 December 2026). Version 1.0.0. License GPL-3.0-only. Sequence based on the author's standard prose-first release prompt.

## Ownership

The coordinating session integrates findings and edits release files. Audit lanes are read-only except for their named report files. The author controls GitHub repository creation and visibility, every push, the tag, the GitHub Release, the Zenodo integration and the site entry; each is a separate approval.

## State: DRAFT

1. Prose checkpoint: abstract and README introduction APPROVED 16 December 2026 ([text](approved-prose-2026-12-16.md)). Title chosen "for now". Slug chosen.
2. Paper assembly: `paper/main.tex` from the agent draft (frozen in `inputs/`), abstract verbatim, plain-prose pass with a change log (`reports/prose-pass-changes.md`).
3. Audits after the paper is stable:
   - Stage 1 isolated attack on the statement packet (`reports/stage1-assembled.md`), started 16 December.
   - P1 search on the assembled claims (`P1-SEARCH-LOG.md`, `reports/priority-assembled.md`), started 16 December.
   - End-to-end proof audit of `paper/main.tex`, including the strengthened Walsh converse in Sections 6.1–6.2 and an equivalence check of the prose pass against the frozen draft.
   - Claims-consistency audit across abstract, introduction, README, prior-work section and records.
4. Integrate, freeze the candidate, manifest, clean-extraction build, `release_audit.py --state candidate`.
5. Stages on separate approvals: private GitHub repository → pre-publication P1 rescan → public → tag and release (Zenodo GitHub integration) → archive verification → site entry → living metadata → ADMITTED.

## Gates

- P1: PARTIAL, accepted by the author (see ADMISSION.md); pre-publication rescan recorded in P1-SEARCH-LOG.md.
- A1: PASS — source notes, the assembled paper, Section 7 and Section 7.4 audited; claims checks and Lean prose checks recorded (see ADMISSION.md).
- R1: builds, manifest and Lean CI pass; tag, archive and DOI pending.

## Obstacle and reach

See ADMISSION.md. Obstacle PARTIAL (no source states the after-sampling worst case as open). Reach PRESENT (Theorem 3).

## Open questions register (not in this release)

Weight-profile criterion; erasure threshold (priority NOT ANTICIPATED AS A WHOLE, proof unaudited); switching curve (16L table discrepancy); mixture extension; a rate of convergence.

## Before the freeze

- Repoint the relative links in the copied reports under `reports/` (they point into the working-notes tree) or move those copies under `inputs/`, which the link check skips.
- Scan every file for private paths and third-party texts before any push.

## Decisions (16 December 2026)

- Abstract and README introduction approved; Walsh sentence revised and approved the same day.
- Slug: the author chose `gaussian-threshold-random-hadamard-rows` on 16 December 2026 (after first agreeing to `gaussian-sums-random-hadamard-rows`); the local folder was renamed before any commit.
- P1 PARTIAL accepted by the author.
- Private GitHub repository created and candidate b95fe0c pushed (author approved).
- The author asked to keep everything private. Public visibility, tag, release, DOI and site entry are on hold.
