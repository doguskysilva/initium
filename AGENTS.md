# Agent notes

Rules for editing the scripts in this repo.

- Every script is idempotent. Re-running it on a set-up machine must not
  duplicate work or fail on things that already exist.
- Start every script with `#!/usr/bin/env bash` and `set -euo pipefail`.
- One script per concern. Put new work in the script that owns that concern,
  or add a new one, rather than growing an unrelated one.
- Pin versions where they exist (e.g. `fonts.sh`, `dev.sh` for lazydocker).
  Say why in a comment when a tool is deliberately unpinned.
- Never run the scripts to test them, on the owner's machine or anywhere else.
  Check them statically: `bash -n` and ShellCheck, as CI does.
- Document decisions in `docs/decisions.md`, under the matching topic. Keep the
  README short.
