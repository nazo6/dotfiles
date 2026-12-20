#!/usr/bin/env node
import { spawnSync } from "node:child_process";

function fail(message) {
  console.error(`gs: ${message}`);
  process.exit(1);
}

const ghq = spawnSync("ghq", ["list", "--full-path"], {
  encoding: "utf8",
  stdio: ["ignore", "pipe", "inherit"],
});
if (ghq.error) {
  fail(ghq.error.code === "ENOENT" ? "ghq not found on PATH" : ghq.error.message);
}
if (ghq.status !== 0) {
  process.exit(ghq.status ?? 1);
}

const fzf = spawnSync("fzf", ["--height", "40%", "--reverse"], {
  input: ghq.stdout,
  encoding: "utf8",
  stdio: ["pipe", "pipe", "inherit"],
});
if (fzf.error) {
  fail(fzf.error.code === "ENOENT" ? "fzf not found on PATH" : fzf.error.message);
}
if (fzf.status !== 0) {
  process.exit(fzf.status ?? 1);
}

const selected = fzf.stdout.replace(/[\r\n]+$/, "");
if (selected) {
  process.stdout.write(`${selected}\n`);
}
