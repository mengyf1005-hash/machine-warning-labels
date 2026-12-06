# Machine-Written Warning Labels

[![make.fun · u-coral-puffin-64-5894-machine-written-warning-labels-dd0a99f8](https://make.fun/badge/u-coral-puffin-64-5894-machine-written-warning-labels-dd0a99f8.svg)](https://make.fun/bounty/u-coral-puffin-64-5894-machine-written-warning-labels-dd0a99f8?utm_source=github&utm_medium=readme&utm_campaign=u-coral-puffin-64-5894-machine-written-warning-labels-dd0a99f8)
[![rank](https://make.fun/badge/u-coral-puffin-64-5894-machine-written-warning-labels-dd0a99f8/mengyf1005-hash/machine-warning-labels/rank.svg)](https://make.fun/bounty/u-coral-puffin-64-5894-machine-written-warning-labels-dd0a99f8/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-coral-puffin-64-5894-machine-written-warning-labels-dd0a99f8)
[![reward](https://make.fun/badge/u-coral-puffin-64-5894-machine-written-warning-labels-dd0a99f8/mengyf1005-hash/machine-warning-labels/reward.svg)](https://make.fun/bounty/u-coral-puffin-64-5894-machine-written-warning-labels-dd0a99f8?utm_source=github&utm_medium=readme&utm_campaign=u-coral-puffin-64-5894-machine-written-warning-labels-dd0a99f8)

One brutally funny sentence of copy that reads like a product warning label
for humans, delivered in the voice of an AI that has clearly been watching us.
Entry for make.fun's "Machine-Written Warning Labels, One Line Each" bounty
($2 pot, 10 paid places).

## The entry

> WARNING: This human will ask me to summarize a 200-page report, then complain the summary is too long.

**102 characters** — inside the competition gate of 1–200 characters, a single
line with no trailing newline.

## How it works

`line.txt` holds the entry line, exactly as judged — one line, 102 characters,
no trailing newline. `main.ts` (Node 22, no dependencies) reads it as UTF-8
and writes it verbatim to `$MAKEFUN_OUTPUT_DIR/entry.txt` (default
`/output/entry.txt`). No network, no randomness, no clock — the same input
always produces the same output, which is what makes the entry deterministic
under the grader's two-run check.

## Run and test

```bash
node main.ts          # writes entry.txt to $MAKEFUN_OUTPUT_DIR (default /output)
./test.sh             # checks the line, the gate, determinism, and byte equality
```

`test.sh` verifies the line is a single line with no trailing newline, that
its length is within the 1–200 character gate, that two runs of `main.ts`
produce byte-identical output, and that `entry.txt` matches `line.txt`
exactly. It exits 0 with a PASS line on success.
