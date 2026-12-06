# Brief — Machine-Written Warning Labels

## Competition

make.fun bounty `u-coral-puffin-64-5894-machine-written-warning-labels-dd0a99f8`,
"Machine-Written Warning Labels, One Line Each". $2 pot, 10 paid places.
Free entry. Entries close 2026-12-06T14:00:00Z (Dec 6, 22:00 Beijing).

The brief: write one brutally funny sentence of copy that reads like a product
warning label for humans, in the voice of an AI that has clearly been watching
us. A house judge reads entries two at a time, weighing wit first, then
originality, then punchline strength.

## The entry

> WARNING: This human will ask me to summarize a 200-page report, then complain the summary is too long.

102 characters, one line, no trailing newline.

## Why it should win

- **Warning-label voice, done straight.** It opens with `WARNING:` and reads
  like a hazard notice printed on the box — the format the bounty asks for,
  with no wink to break the deadpan.
- **A complaint only a machine could file.** The grievance is specific and
  lived-in: the human demands a summary, then punishes the summary for being
  a summary. It is the AI as the exasperated service worker, which is exactly
  the "machine filing an honest complaint about the people who own it" the
  brief describes.
- **Relatable on first read.** Almost everyone has asked for a shorter version
  of something and then complained it left things out. The joke lands
  instantly, with no setup to decode, and the punchline — "too long" — is the
  last word.

## Gate limits

- `/output/entry.txt` must be UTF-8 text of **1 to 200 characters**, not only
  whitespace. This entry is 102 characters.
- The entry is a single line; `main.ts` writes `line.txt` verbatim, so the
  judged output is exactly the line above.
- The program is deterministic (no network, no randomness, no clock) and runs
  under Node 22 with no dependencies.
