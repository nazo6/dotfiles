#!/usr/bin/env node
import { spawnSync } from "node:child_process";
import os from "node:os";
import path from "node:path";

const UPDATE_URL = "https://github.com/nazo6/dotfiles";

function dataDir() {
  if (process.env.MISE_DATA_DIR) {
    return process.env.MISE_DATA_DIR;
  }
  if (process.env.XDG_DATA_HOME) {
    return path.join(process.env.XDG_DATA_HOME, "mise");
  }
  if (process.platform === "win32") {
    const localAppData =
      process.env.LOCALAPPDATA || path.join(os.homedir(), "AppData", "Local");
    return path.join(localAppData, "mise");
  }
  return path.join(os.homedir(), ".local", "share", "mise");
}

const repoDir = path.join(dataDir(), "bootstrap-repo");

function run(command, args) {
  const result = spawnSync(command, args, { stdio: "inherit" });
  if (result.error) {
    console.error(`dot: ${result.error.message}`);
    process.exit(1);
  }
  process.exit(result.status ?? 1);
}

function usage() {
  console.log(`usage: dot [cd | apply | update | status | edit [file]]
  cd       dotfiles ディレクトリへ移動
  apply    dotfiles を適用 (--force などはそのまま渡せます)
  update   git pull して適用
  status   適用状態を表示
  edit     dotfiles のファイルを編集`);
}

const [command = "", ...args] = process.argv.slice(2);

switch (command) {
  case "path":
    console.log(repoDir);
    break;
  case "apply":
    run("mise", ["-C", repoDir, "dotfiles", "apply", "--yes", ...args]);
    break;
  case "update":
  case "up":
    run("mise", [
      "bootstrap",
      "--from",
      UPDATE_URL,
      "--update",
      "--yes",
      ...args,
    ]);
    break;
  case "status":
    run("mise", ["-C", repoDir, "dotfiles", "status"]);
    break;
  case "edit": {
    const file = args[0] || "mise.toml";
    const editor = process.env.EDITOR || "nvim";
    run(editor, [path.join(repoDir, file)]);
    break;
  }
  default:
    usage();
    process.exit(1);
}
