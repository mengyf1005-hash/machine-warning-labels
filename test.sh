#!/usr/bin/env bash
# Checks for the Machine-Written Warning Labels one-liner entry:
# (a) line.txt is a single line with no trailing newline,
# (b) its character count is inside the competition gate (1-200),
# (c) two runs of main.ts produce byte-identical entry.txt files,
# (d) entry.txt matches line.txt exactly.
# Exit 0 with a PASS line on success, non-zero with a FAIL line otherwise.
set -u
cd "$(dirname "$0")"

fail() {
  echo "FAIL: $1" >&2
  exit 1
}

# (a) Single line, no trailing newline.
lines="$(awk 'END { print NR }' line.txt)"
[ "$lines" -eq 1 ] || fail "line.txt has $lines lines, expected exactly 1"
[ "$(tail -c 1 line.txt | wc -l)" -eq 0 ] || fail "line.txt ends with a trailing newline"

# (b) Character count inside the 1-200 gate.
chars="$(wc -m < line.txt)"
[ "$chars" -ge 1 ] && [ "$chars" -le 200 ] || fail "line.txt is $chars characters, outside the 1-200 gate"
echo "line.txt: $chars characters (gate: 1-200)"

# (c) Run main.ts twice into separate output dirs; outputs must be identical.
tmp1="$(mktemp -d)"
tmp2="$(mktemp -d)"
trap 'rm -rf "$tmp1" "$tmp2"' EXIT
MAKEFUN_OUTPUT_DIR="$tmp1" node main.ts || fail "first run of main.ts failed"
MAKEFUN_OUTPUT_DIR="$tmp2" node main.ts || fail "second run of main.ts failed"
cmp -s "$tmp1/entry.txt" "$tmp2/entry.txt" || fail "two runs of main.ts produced different entry.txt files"

# (d) The produced entry must match the source line byte for byte.
cmp -s "$tmp1/entry.txt" line.txt || fail "entry.txt does not match line.txt byte for byte"

echo "PASS: single line, no trailing newline, $chars chars, deterministic output, entry.txt matches line.txt"
