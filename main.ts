import { readFileSync, writeFileSync, mkdirSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

// Resolve line.txt from this program's own folder, not the working
// directory: the grader runs with cwd / and the repository mounted read-only
// at /bot, so a relative path would point nowhere. The entry line lives in
// line.txt beside this program. Read it exactly as written — no trimming,
// no added newline — and hand it to the grader verbatim. The file is the
// entry; this program is only the courier.
const linePath = join(dirname(fileURLToPath(import.meta.url)), "line.txt");
const line: string = readFileSync(linePath, "utf8");

// The grader sets MAKEFUN_OUTPUT_DIR (its /output); locally it defaults
// to /output/entry.txt, matching the competition's gate path.
const outDir: string = process.env.MAKEFUN_OUTPUT_DIR || "/output";
mkdirSync(outDir, { recursive: true });
writeFileSync(join(outDir, "entry.txt"), line, "utf8");
