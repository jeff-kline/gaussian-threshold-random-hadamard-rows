# Structural criterion: review record (coordinator, Opus 5.5, 16 December 2026)

Note audited: structural-criterion-2026-12-16.md (one Codex attempt).

| Stage | Model | Saw | Verdict |
|---|---|---|---|
| Stage 1, isolated failure search | Claude Opus 5.5 | statement packet + released paper only | NOT-BROKEN (A–E); D's atom is a limit, below 2/3 for every finite r |
| Stage 2, proof audit | Claude Opus 5.5 | note + released paper | VERIFIED (A conditional on the paper's audited lemmas; B/C for every k=o(N); D; E); no correctness errata, five optional |
| Priority | Claude Sonnet 5.5 | packet, earlier logs | A PARTLY KNOWN (BCG 2020 Thm 1.1, same operator, average over directions, sufficiency only); B NOT FOUND in sources searched; D PARTLY KNOWN (k-wise independent CLT failures; embedding not found) |

Stage 1 sealed before this record; hashes (SHA-256):

c54a7f16ec7c585bc58ce4575ddc2e5ce5fffc545beb08be5ebde189003e8523 structural-stage1-packet-2026-12-16.md
98ef324f49284dcff50be60a7c60056e127c0a7b58b3a455b446ddc47e6a827f structural-stage1-2026-12-16.md
60bc99288db7a791445e60f553ce7893ff97968e8b42978efb885ece968c6962 structural-stage2-2026-12-16.md
2059ef66d87e365bd340cd56a3772a3aa70fd977c9e70f91b4f4a9f8ffbd9c62 structural-priority-2026-12-16.md
fdc667998daa451f8b02b418a50a7d110b25ec26f4edb0081981adee93f35b39 structural-criterion-2026-12-16.md

Coordinator notes: Stage 1's "C unproved" refers to its own statement-only exposure; Stage 2 checked the note's proof of C (§3.1–3.3) step by step. The condition on A is discharged by the earlier audits of Sections 2–5 and 7 (audit/reports/section7-audit.md and the source-note audits). Wording to keep if folded in: the atom has mass 2/3 − 2/(3t^2) → 2/3; Theorem A reaches nearly linear k only for s ≥ N(k/N)^C; uniformity over T in C.

Repository copies (16 December 2026): the copies of the Stage 1 and Stage 2 reports in audit/reports have one local scratch-script path each replaced by "[local scratch script; path redacted]", so their hashes differ from the sealed workspace originals listed above; nothing else was changed.
