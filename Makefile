.PHONY: paper
PDFLATEX ?= pdflatex
export SOURCE_DATE_EPOCH = 1797444000
export FORCE_SOURCE_DATE = 1
export TZ = UTC

paper:
	@mkdir -p build
	$(PDFLATEX) -halt-on-error -interaction=batchmode -output-directory=build paper/main.tex
	$(PDFLATEX) -halt-on-error -interaction=batchmode -output-directory=build paper/main.tex
	$(PDFLATEX) -halt-on-error -interaction=batchmode -output-directory=build paper/main.tex
	cp build/main.pdf paper/main.pdf

# Lean 4 formalization (Lean v4.36.0, Mathlib pinned in lean/lake-manifest.json); needs elan and network access.
lean:
	cd lean && lake exe cache get && lake build GaussThreshold && lake env lean GaussThresholdAudit.lean
.PHONY: lean
