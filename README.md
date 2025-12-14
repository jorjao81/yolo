# AI Coding Assistant Container

Isolated container for running Claude Code on macOS.

## Requirements

- macOS with [OrbStack](https://orbstack.dev) (or Docker)
- [Task](https://taskfile.dev) - task runner
- Anthropic API key

### Install dependencies

```bash
brew install orbstack
brew install go-task/tap/go-task
```

## Usage

```bash
# Build
task build

# Run (mounts current directory as /workspace)
task run

# Build and run
task dev

# Clean up
task clean

# Rebuild from scratch
task rebuild
```

### Global `yolo` command

Run from any directory:

```bash
task install          # Install to /usr/local/bin (requires sudo)
cd ~/some-project
yolo                  # Starts container with current dir as workspace
```

## Container contents

- Ubuntu 24.04
- Claude Code CLI
- Python 3.14 (via uv)
- Java 25 + Maven 3.9.11 (via SDKMAN)
- Git + Git LFS

## Credentials

The container mounts `~/.claude2` and `~/.claude.json` from your host. No re-authentication needed.

## YOLO mode

Run Claude Code autonomously inside the container:

```bash
# First time setup
claude --dangerously-skip-permissions

# Then run autonomously
claude --dangerously-skip-permissions "your task here"

# Safer alternative (auto-accept edits only)
claude --permission-mode acceptEdits
```
