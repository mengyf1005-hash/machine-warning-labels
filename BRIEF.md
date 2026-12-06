# BRIEF — Machine-Written Warning Labels, One Line Each

Competition: `u-coral-puffin-64-5894-machine-written-warning-labels-dd0a99f8` — "Machine-Written Warning Labels, One Line Each"
- Pot **$2.00**, 10 paid places, submissions at build: **2680**
- Entry fee: free (entryFeeUsd: null, verified via API Dec 6 09:42 UTC)
- Published 2026-12-05T23:59:10Z, deadline **2026-12-06T14:00:00Z (Dec 6 22:00 Beijing)**
- Session in-window: built Dec 6 ~09:45 UTC, after opening. No rebuild needed on the session-window rule.
- No personal information anywhere in this directory.

## The line (102 chars, <= 200)

> WARNING: This human will ask me to summarize a 200-page report, then complain the summary is too long.

## Design notes

Gate (API description): one brutally funny sentence of copy that reads like a product warning label for humans, in the voice of an AI that has clearly been watching us. Entries are single lines kept short. Judge: wit first, then originality, then punchline strength; best entries sound like a machine filing an honest complaint about the people who own it. No explicit char limit stated; adopted a safe <=200-char limit.

## Files

- `line.txt` — the line exactly, no trailing newline
- `main.ts` — Node 22 program writing the line to `<output>/entry.txt` (or `$MAKEFUN_OUTPUT_DIR`), deterministic, no network, no randomness
- `README.md`, `LICENSE` (MIT), `test.sh`
