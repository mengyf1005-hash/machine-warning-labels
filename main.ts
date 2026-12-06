// Machine-Written Warning Labels, One Line Each — u-coral-puffin-64-5894-machine-written-warning-labels-dd0a99f8
// This program writes the entry line, exactly, to <output>/entry.txt.
// No trailing newline: the file holds the line and nothing else, so its
// character count is the line's character count (102).
import { mkdirSync, writeFileSync } from "node:fs";
import { join } from "node:path";

const LINE =
  "WARNING: This human will ask me to summarize a 200-page report, then complain the summary is too long.";

const outDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
mkdirSync(outDir, { recursive: true });
writeFileSync(join(outDir, "entry.txt"), LINE, "utf8");
