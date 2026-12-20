#!/bin/sh
# Run all test scripts of the paper from the paper folder and write tests/OUTPUT.txt (about 6 minutes in total).
# Needs python3 with numpy (t4). Tests are tests, not proofs. Map of scripts to statements: NOTES.md.
cd "$(dirname "$0")/.." || exit 1
OUT=tests/OUTPUT.txt
{
  echo "### Output of the test scripts of main.tex, run with sh tests/run_all.sh on $(date -u +%Y-%m-%d) ($(python3 --version 2>&1))."
  for t in t1_walk_wire.py t2_normalization.py t3_formula_shift.py t4_subdivision.py t5_constants.py t6_face.py t7_subtraction.py t8_referee_walk.py t9_counting.py; do
    echo; echo "===== python3 tests/$t"; start=$(date +%s)
    python3 tests/$t 2>&1
    echo "----- exit code $? ; $(( $(date +%s) - start )) s"
  done
} > "$OUT"
echo "scripts with exit code 0: $(grep -c '^----- exit code 0' "$OUT") of $(grep -c '^=====' "$OUT"); lines ALL PASS: $(grep -c '^ALL PASS' "$OUT")"
