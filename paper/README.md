# An Improved Block Sensitivity Bound for Boolean Functions of Degree Six

**GPT 6.3 Astra and Churui Ou** · Preprint v1.0.1 · 14 December 2026

[Paper (PDF)](paper.pdf) · [LaTeX source](latex-source.zip) · [Verification supplement](verification.zip) · [SHA-256 checksums](SHA256SUMS)

Every Boolean function of real degree at most six has block sensitivity at most 19. This improves the previous upper bound of 20. The lower example gives 18. Whether 19 is attainable remains open in this paper.

The [original public proof record](https://github.com/YCTS-otree/boolean-degree-six-bound/commit/faaf0dcf1edcb551be52d75e7adfaa32477b462b) appeared on 13 December 2026. The manuscript describes the contributions of the human organizer and the Codex agents using MathRSI. The work has not been peer reviewed.

## Reproduction

Run the following command in this directory to verify all four files.

~~~sh
sha256sum -c SHA256SUMS
~~~

Extract latex-source.zip to a separate directory and run Tectonic on paper.tex. The bibliography is included in the source.

Extract verification.zip to a different directory. Run the following command there with Python 3.10 or later and assertions enabled.

~~~sh
python -B replay.py
~~~

The output should match EXPECTED.txt. The supplement README explains how to check Obstruction.lean using Lean 4.33.1 and the pinned Mathlib revision. The eight Lean lemmas cover parts of the proof under explicit assumptions.

The proof uses the unrestricted extremal calculation in Figure 1 of [Markström and Talbot](https://doi.org/10.1002/jcd.20223). The supplement does not repeat their enumeration or formalize the full argument from the Boolean cube.
