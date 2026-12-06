#!/bin/sh
# Tests for Machine-Written Warning Labels, One Line Each — u-coral-puffin-64-5894-machine-written-warning-labels-dd0a99f8
set -eu
cd "$(dirname "$0")"
fail=0
check() { name="$1"; shift; if "$@"; then echo "PASS: $name"; else echo "FAIL: $name"; fail=1; fi; }
LINE=$(cat line.txt)
LEN=$(python3 -c "import sys; print(len(open('line.txt', encoding='utf-8').read()))")
NLINES=$(grep -c '' line.txt || true)
check "line.txt exists and is non-empty" test -s line.txt
check "single line (exactly 1 line)" test "$NLINES" -eq 1
check "no trailing newline" test "$(tail -c 1 line.txt | wc -l | tr -d ' ')" -eq 0
check "102 chars, <= 200" test "$LEN" -le 200
check "char count is 102" test "$LEN" -eq 102
check "exactly one sentence (one terminal period)" test "$(grep -o '\.' line.txt | wc -l | tr -d ' ')" -eq 1
check "ends with a period" test "${LINE%\.}" != "$LINE"
check "no lists / no setup markers" sh -c '! grep -qE "^(1\.|-|\\*)" line.txt'
check "reads as a warning label" sh -c 'grep -q "^WARNING:" line.txt'
check "machine voice, first-person complaint" sh -c 'grep -q "ask me to summarize" line.txt'
rm -rf /tmp/warning-labels-out1 /tmp/warning-labels-out2
MAKEFUN_OUTPUT_DIR=/tmp/warning-labels-out1 node main.ts
MAKEFUN_OUTPUT_DIR=/tmp/warning-labels-out2 node main.ts
check "main.ts run 1 produced entry.txt" test -s /tmp/warning-labels-out1/entry.txt
check "two runs byte-identical" cmp -s /tmp/warning-labels-out1/entry.txt /tmp/warning-labels-out2/entry.txt
check "entry.txt matches line.txt byte-for-byte" cmp -s /tmp/warning-labels-out1/entry.txt line.txt
check "no email addresses in deliverables" sh -c '! grep -E "[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}" line.txt main.ts README.md LICENSE BRIEF.md'
check "no home paths in deliverables" sh -c '! grep -F "/home/hatch" line.txt main.ts README.md LICENSE BRIEF.md'
check "no phone-like strings in deliverables" sh -c '! grep -E "1[0-9]{10}" line.txt main.ts README.md LICENSE BRIEF.md'
if [ "$fail" -eq 0 ]; then echo "ALL TESTS PASSED"; else echo "SOME TESTS FAILED"; exit 1; fi
