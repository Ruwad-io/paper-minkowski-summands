> **This paper is now part of** “The price of subtraction for the assignment problem”: https://github.com/Ruwad-io/papers/tree/main/price-of-subtraction. This repository is kept as a read-only archive.

# Which subtrahends can compute the assignment problem?

**Sameh Mohamed** — Ruwad, Paris, France — abonur@ruwad.io

> **Superseded:** this paper is merged into *The price of subtraction for the assignment problem*
> ([paper-price-of-subtraction](https://github.com/Ruwad-io/paper-price-of-subtraction),
> doi:[10.5281/zenodo.25506431](https://doi.org/10.5281/zenodo.25506431)).

Paper, computer checks and Lean 4 formalisation. arXiv: *to be added*. DOI: [10.5281/zenodo.25544872](https://doi.org/10.5281/zenodo.25544872).

<!-- figure -->
![Two polygons and their Minkowski sum, the shape obtained by adding every point of one to every point of the other.](figure.png)

*Every point of P plus every point of Q. The paper asks which hidden shapes Q can help; the answer: only ones with an enormous number of corners. Here Q has 4.* Figure drawn for [ruwad.io/research](https://ruwad.io/research/).
<!-- /figure -->

## In plain words

Suppose you want to assign one job to each of 30 workers to get the highest total score.
There are more than 10³² possible assignments. A circuit can try all of them and take the
maximum, but its size quickly becomes prohibitive.

What must a small circuit that also uses subtraction look like? Its output can be written
as the difference of two functions built from addition, maximum and positive scaling.
We show that if the circuit size grows only polynomially in the number of workers, then
the polytope representing the subtracted function must have exponentially many vertices.
This rules out several simple choices for the subtracted term.

## Technical summary

Every $`(\max,+,-)`$ circuit, and every ReLU network, that computes the value $`f_{B_n}(w)=\max_\pi\sum_iw_{i\pi(i)}`$ of the assignment problem splits as $`f_{B_n}=f_R-f_Q`$, where $`R=B_n+Q`$ is a Minkowski sum with the Birkhoff polytope and $`f_R`$, $`f_Q`$ are computed by monotone circuits with positive scalar gates (STCs) of comparable size. Without subtraction ($`Q=\{0\}`$) exponential size is necessary (Hertrich and Stargalla), and recent preprints claim polynomial size with subtraction. We prove necessary conditions for any family of polytopes $`Q=Q_n`$ for which $`f_{B_n+Q}`$ on all real inputs has polynomial-size STCs. Such a $`Q`$ has zero-margin dimension $`\Omega(n^2)`$, a zero-margin edge with $`\Omega(n\ln\ln n/\ln n)`$ non-zero entries and $`e^{\Omega(n\ln\ln n)}`$ pairwise non-parallel zero-margin edges. In particular $`Q`$ has $`e^{\Omega(n\ln\ln n)}`$ vertices. This excludes translations, generalized permutahedra, zonotopes with polynomially many generators and Minkowski sums of polynomially many polytopes with polynomially many vertices each. The proofs combine the rectangle bound of Hertrich and Stargalla with face selection and subdivided Ramanujan graphs. We also prove a Boolean analogue for satisfiability encoded by clause-deletion bits. If $`P-Q`$ separates uniquely satisfiable from unsatisfiable $`3`$-CNFs with margin $`\delta`$, $`P`$ has a polynomial-size monotone real circuit of bounded fan-in and $`Q`$ is non-decreasing, then $`Q`$ has range at least $`\delta M`$ up to a polylogarithmic factor, $`M`$ the number of clauses, and this is tight. A companion paper measures the same subtraction by the formal degree.

## Contents

```
paper/   main.tex, main.pdf
code/    computer checks and certificates cited in the paper
lean/    Lean 4 project MinkowskiSummands: statements of the paper checked in Lean
```

## Build the paper

```bash
cd paper && latexmk -pdf main.tex
```

## Run the computer checks

Python 3.10 or later, with `pip install numpy scipy`.

```bash
cd code && bash run_all.sh
```

File names cited in the paper are relative to `code/`.

## Check the Lean proofs

Lean 4.37.0 and Mathlib v4.37.0 (pinned in `lean/lean-toolchain` and `lean/lake-manifest.json`).

```bash
cd lean
lake exe cache get      # downloads the compiled Mathlib
lake build
bash check_axioms.sh    # every constant uses only propext, Classical.choice, Quot.sound
```

No `sorry` and no `axiom`. Results cited from other works are explicit hypotheses of the
Lean theorems. `lean/ETAT.md` lists the statements of the paper checked in Lean.

## Cite

```bibtex
@misc{Mohamed2026MinkowskiSummands,
  author = {Sameh Mohamed},
  title  = {Which subtrahends can compute the assignment problem?},
  year   = {2026},
  note   = {arXiv: to be added},
  doi    = {10.5281/zenodo.25544872},
  url    = {https://github.com/Ruwad-io/paper-minkowski-summands}
}
```

## Licence

Code and Lean files: Apache License 2.0 (`LICENSE`).
Text and figures of the paper: CC BY 4.0 (`LICENSE-TEXT`).
