# Status of the Lean formalisation

Lean 4.37.0, Mathlib v4.37.0. Package `MinkowskiSummands`. Build with `lake build`, then run `bash check_axioms.sh`.

A statement is listed as checked when the Lean theorem is the statement of the paper and every
step of its proof inside the paper is checked too. Results cited from other works are never axioms:
when needed they are explicit hypotheses of the Lean theorem. Labels are those of `paper/main.tex`.

- **Checked:** Theorem `thm:face-rect`, Theorem `thm:faces`, Lemma `lem:select`, Lemma `lem:prune`, Lemma `lem:empty`, Lemma `lem:basis`, Lemma `lem:split`, Lemma `lem:dc`; Theorem `thm:transl` (part (a)); Corollary `cor:classes` (parts (a) and (b)); Theorem `thm:necessary` (part (b)); Lemma `lem:accumulation` (under weaker hypotheses); Proposition `prop:upper` (part (a), for any monotone Boolean function).
- **Partly checked:** Theorem `thm:necessary` (part (a): the bounds on $k$ and $u$, not the asymptotic forms); Corollary `cor:count` (the inequalities on $\delta$).

The other statements are proved in the text only.
