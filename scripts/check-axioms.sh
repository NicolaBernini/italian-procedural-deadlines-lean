#!/usr/bin/env bash
set -euo pipefail

output="$(lake env lean Axioms.lean)"
printf '%s\n' "$output"
printf '%s\n' "$output" | python3 -c '
import re
import sys
prefix = "ItalianProceduralDeadlines."
expected = {prefix + name for name in (
    "firstEligible_iff", "adjust_ok_iff", "unconfirmed_refuses", "exhausted_iff"
)}
allowed = {"propext", "Classical.choice", "Quot.sound"}
for line in sys.stdin:
    match = re.fullmatch(r"\x27([^\x27]+)\x27 (?:does not depend on any axioms|depends on axioms: \[(.*)\])", line.rstrip("\n"))
    if not match or match[1] not in expected:
        sys.exit(f"Unexpected axiom output: {line.rstrip()}")
    expected.remove(match[1])
    extra = {a.strip() for a in (match[2] or "").split(",") if a.strip()} - allowed
    if extra:
        sys.exit(f"Unexpected axioms for {match[1]}: {sorted(extra)}")
if expected:
    sys.exit(f"Missing declarations: {sorted(expected)}")
'
