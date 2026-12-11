// Same spawn as gardener executor.ts:445-449 and safePlannerEnvironment (:700-707).
const { spawn } = require("node:child_process");
const fs = require("node:fs");
const path = require("node:path");
const workspace = process.env.GITHUB_WORKSPACE;
const home = path.join(workspace, ".gardener", "runner-home");
fs.mkdirSync(home, { recursive: true, mode: 0o700 });
const env = { GITHUB_WORKSPACE: workspace, HOME: home };
for (const n of ["PATH","LANG","LC_ALL","CI","RUNNER_OS","RUNNER_ARCH","GITHUB_REPOSITORY","GITHUB_SHA","GITHUB_REF","GITHUB_EVENT_NAME"])
  if (process.env[n] !== undefined) env[n] = process.env[n];
const child = spawn("/bin/bash", ["--noprofile","--norc","-o","pipefail","-c", process.env["INPUT_COMMAND"]],
  { cwd: workspace, detached: true, env, stdio: ["ignore","inherit","inherit"] });
child.on("exit", (code) => process.exit(code ?? 1));
