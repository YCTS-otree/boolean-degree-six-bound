# BC-001 · Block sensitivity at real degree six

**Theorem.** On a Boolean cube of any finite dimension, every Boolean-valued function of real multilinear degree at most six has block sensitivity at most **19**.

This research record contains the [written proof](PROOF.md), a [second derivation](independent/README.md), exact checks and partial Lean verification. It is not peer reviewed. The known lower bound is 18. We do not determine whether 19 occurs, and make no improvement claim for the [degree–sensitivity exponent](https://teorth.github.io/optimizationproblems/constants/37a.html).

The proof uses an integral spectral deficit at both ends of the cube. It would force a forbidden-configuration-free triple graph on twenty vertices with at least 381 edges. The external input is K. Markström and J. Talbot, *On the density of 2-colorable 3-graphs in which any four points span at most two edges*, J. Combin. Des. 18 (2010), 105–114, [doi:10.1002/jcd.20223](https://doi.org/10.1002/jcd.20223), **Figure 1**, unrestricted case. We rely on the published extremal computation.

## Verification

Use Python 3.10 or later, with assertions enabled.

```
python -B replay.py
python -B profiles.py 20,6
python -B independent/check.py
```

The first command compares the Newton and Walsh calculations with each other and with the supplied data. The proof does not require their enumeration. For SHA-256 verification use sha256sum -c SHA256SUMS in the repository root.

With Lean 4.33.1 and Mathlib at 0df444a360eaa60ab8c11dca51a86af692955474 use lake env lean on the absolute path of Obstruction.lean from the Mathlib environment. AXIOMS.txt gives the eight transitive audits. The code proves integer estimates, endpoint implications, triple counting and the abstract incidence/deletion argument conditional on its stated inputs. The derivation of the moments from the Boolean cube, the Fourier and block reductions, the incidence interpretation and the external extremal theorem remain written inputs. This is not an end-to-end kernel proof.

## Attribution and provenance

[Wei et al.](https://github.com/exusiaiwei/degree-sensitivity-lean) and [Eriksson, Table 2](https://airr.science/papers/ARR-2026-783NR17VBE9XSVWM/versions/v1/) report the comparison bound 20. Fourier granularity, Parseval and block compression are established methods. See also [Pinho](https://hexagonmath.org/pdf/2610.00694v2). Relations with triple graphs occur in [Amano](https://www.uni-ulm.de/fileadmin/website_uni_ulm/iui.inst.190/Mitarbeiter/toran/beatcs/column101.pdf) and degree-five work of [Towell](https://github.com/queelius/boolean-degree-sensitivity) and [Wu](https://github.com/Zhaorui-Wu/boolean-degree-five-sensitivity). We claim only the specific combination of the degree-six endpoint certificate and weighted edge deletion, and the resulting bound. No equivalent result was located in the sources checked on 13 December 2026. This does not establish world priority.

The repository owner organized the research and set the verification goals. OpenAI Codex agents developed the derivation, independent internal checks, Python programs and Lean lemmas with MathRSI workflow guidance. No external human refereeing is implied. Source checkpoints in the originating local project were 2d9f87b, 8e2f1e0 and 4658cf32c46fa0fff1ec43d948d9f0af1081f7f2. For public citation, use the full commit identifier of this GitHub record and its date. SHA256SUMS covers the contents other than the manifest itself.
