# Relevo

**English** · [Español](README.es.md)

**Verifiable context for coding agents: read before touching.**

Relevo makes your agent summarize a project in a `CONTEXT_PACK.md` of at most 120 lines, so the next session (or another agent) can continue without guessing.

![Flow: the agent reads the repo, writes the context pack and check.sh validates it](docs/img/system.png)

## Contents
| File | Purpose |
|---|---|
| `AGENTS.md` | Rules the agent follows |
| `CONTEXT_PACK.md` | Project state template |
| `scripts/check.sh` | Format checker |
| `LICENSE`, `NOTICE` | Apache-2.0 license and attribution |

## Requirements
- Git.
- A coding agent with access to your project files.
- A POSIX shell for the checker. On Windows, Git Bash (part of Git for Windows) or WSL.

## Installation
Run from your project root and replace `TU_USUARIO` with the repo owner.

### Linux and macOS
```sh
git clone https://github.com/TU_USUARIO/relevo.git /tmp/relevo
mkdir -p scripts
cp -i /tmp/relevo/AGENTS.md /tmp/relevo/CONTEXT_PACK.md .
cp -i /tmp/relevo/scripts/check.sh scripts/
```

### Windows (PowerShell)
```powershell
git clone https://github.com/TU_USUARIO/relevo.git "$env:TEMP\relevo"
New-Item -ItemType Directory -Force scripts | Out-Null
foreach ($f in "AGENTS.md", "CONTEXT_PACK.md", "scripts\check.sh") {
  if (Test-Path $f) { Write-Host "Already exists, skipped: $f" }
  else { Copy-Item "$env:TEMP\relevo\$f" $f }
}
```
Run the checker from Git Bash.

If you already have an `AGENTS.md`, keep it and add Relevo's rules to it by hand. Private repos require authenticated Git.

## Usage
Tell your agent:

> Follow AGENTS.md. The current slice is: <describe the goal>.

If it does not read `AGENTS.md` on its own, ask it to. Review the result before relying on it.

## Verification
```sh
sh scripts/check.sh           # format: line count, SPDX, sections
sh scripts/check.sh --strict  # also: no PENDING fields
```

![Checker output: normal mode passes, strict mode reports pending fields](docs/img/check.png)

*Image generated from real output on Linux.*

A fresh template passes the first and fails the second. The checker does not prove the data is true: check it against the cited sources.

## Workflow
1. Define the slice.
2. The agent reads the repo and updates the context pack.
3. Run the checker and resolve pending items.
4. The agent implements.
5. Before ending the session, the agent updates the pack.

## Troubleshooting
- **`CONTEXT_PACK.md not found`**: run the checker from the project root.
- **`max 120`**: summarize and link to sources instead of copying them.
- **`PENDING fields remain`**: provide the information or confirm it does not apply.

## License
Apache-2.0. Copyright 2026 J5 Studio & Ja5vii. See `LICENSE` and `NOTICE`.
