import { execSync } from "node:child_process";
import { readFileSync } from "node:fs";

process.chdir(process.env.CLAUDE_PROJECT_DIR ?? ".");

const allowed =
  /^(?:v\d\S*|See \S+|(?!TODO|FIXME|HACK|XXX|NOTE)[A-Z][\w'&/.-]*(?: [\w'&/.-]+){0,4}(?<!\.))$/;
const quoted = /"[^"]*"|'[^']*'/g;
const base = process.argv[2] ?? "origin/main";
const languages = [
  {
    files: '"*.yml" "*.yaml" ".github/scripts/*.ps1"',
    comment: /(?<![^\s<])#/,
  },
  { files: '".github/scripts/*.mjs"', comment: /(?<!\S)\/(?:\/|(?=\*))/ },
];

const broken = languages.flatMap(({ files, comment }) => {
  const git = (command) =>
    execSync(`git ${command} -- ${files}`, { encoding: "utf8" });

  const diff = git(`diff --unified=0 --no-color --merge-base ${base}`);
  const changedLines = (diff.match(/^\+.*/gm) ?? []).map((line) =>
    line.slice(1),
  );
  const newFiles = git("ls-files -z --others --exclude-standard").split("\0");
  const newLines = newFiles
    .filter(Boolean)
    .flatMap((file) => readFileSync(file, "utf8").split(/\r?\n/));

  return [...changedLines, ...newLines].filter((line) => {
    const code = line.replace(quoted, (text) => "_".repeat(text.length));
    const marker = comment.exec(code);
    if (!marker) return false;
    const text = line.slice(marker.index + marker[0].length);
    return !allowed.test(text.trim());
  });
});

if (broken.length) {
  console.error(
    `Remove these comments. Only a one-line label of up to five words or "See <path or URL>" is allowed. Put how it works in names, and why in an ADR.\n${broken.join("\n")}`,
  );
  process.exitCode = 2;
}
