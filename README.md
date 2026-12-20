# Which subtrahends can compute the assignment problem? Lower bounds for (max,+,-) circuits through Minkowski summands

**Sameh Mohamed** — Ruwad, Paris, France — abonur@ruwad.io

Paper, computer checks and Lean 4 formalisation. arXiv: *to be added*. DOI: [10.5281/zenodo.25446093](https://doi.org/10.5281/zenodo.25446093).

## In plain words

Three workers and three jobs: each worker is good at some jobs. There are 6 ways to give
each worker one job, and you want the way with the highest total value. This is the
*assignment problem*. With 30 workers there are more ways than atoms in the universe, yet
good methods solve it fast.

Neural networks built from "add", "take the larger" and "subtract" can compute the best
value. Without subtraction, any such network must be enormous (Hertrich and Stargalla).
Recent preprints claim that subtraction makes small networks possible. Every such network
secretly computes "big monotone part minus another monotone part". This paper asks what
the subtracted part must look like, and proves that it must itself be very complex: it has
a huge number of corners, exponential in the number of workers. Many simple choices are
ruled out.

Why it matters: it explains what any small network for this classic problem has to hide,
and gives the same kind of answer for logic puzzles.

## Technical summary

Every $`(\max,+,-)`$ circuit, and every ReLU network, that computes the value $`f_{B_n}(w)=\max_\pi\sum_iw_{i\pi(i)}`$ of the assignment problem splits as $`f_{B_n}=f_R-f_Q`$, where $`R=B_n+Q`$ is a Minkowski sum with the Birkhoff polytope and $`f_R`$, $`f_Q`$ are computed by monotone circuits with positive scalar gates (STCs) of comparable size. Without subtraction ($`Q=\{0\}`$) exponential size is necessary (Hertrich and Stargalla), and recent preprints claim polynomial size with subtraction. So some subtrahend $`Q`$ works, and we ask which. Our main result is a list of necessary conditions: if $`f_{B_n+Q}`$ has an STC of size $`s`$, then $`Q`$ has zero-margin dimension at least $`(n/O(\log s))^2`$, a zero-margin edge with at least $`c n\ln\ln s/\ln s`$ non-zero entries, and at least $`\exp(c n\ln n/\ln s)`$ pairwise non-parallel zero-margin edges. Consequently translations, generalized permutahedra, zonotopes with polynomially many generators and Minkowski sums of polynomially many small polytopes never work, and every working subtrahend of polynomial size has $`e^{\Omega(n)}`$ vertices. The proofs combine the rectangle bound of Hertrich and Stargalla with face selection and subdivided Ramanujan graphs. For satisfiability, given by clause-deletion bits, we show the Boolean analogue: if $`P-Q`$ separates uniquely satisfiable from unsatisfiable $`3`$-CNFs with margin $`\delta`$ and $`P`$ is a polynomial-size monotone real circuit, then $`Q`$ has range at least $`\delta M`$ up to a polylogarithmic factor, $`M`$ the number of clauses, and this is tight. A companion paper measures the same subtraction by the formal degree.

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

## Use of AI

The author used generative AI tools in the preparation of this work, including for proofs
and code, and takes full responsibility for its content.

## Cite

```bibtex
@misc{Mohamed2026MinkowskiSummands,
  author = {Sameh Mohamed},
  title  = {Which subtrahends can compute the assignment problem? Lower bounds for (max,+,-) circuits through Minkowski summands},
  year   = {2026},
  note   = {arXiv: to be added},
  doi    = {10.5281/zenodo.25446093},
  url    = {https://github.com/Ruwad-io/paper-minkowski-summands}
}
```

## Licence

Code and Lean files: Apache License 2.0 (`LICENSE`).
Text and figures of the paper: CC BY 4.0 (`LICENSE-TEXT`).
