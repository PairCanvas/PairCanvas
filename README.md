# PairCanvas

**Your AI canvas, anywhere**

**English** · [简体中文](README.zh-CN.md)　 [5-Minute Walkthrough](docs/tutorial.md) · [Feature Guide](docs/features.md) · [Website](https://paircanvas.com/) · [Downloads (`v0.10.0-alpha.2`)](https://github.com/PairCanvas/PairCanvas/releases/tag/v0.10.0-alpha.2)

**One-line install** · Apple silicon Mac · Developer ID signed native Rust engine (~7.2 MiB, zero Node dependency)

### Quick install (Terminal)

Use `orca` for one-click setup across Orca's agents (Codex with Orca split-browser `env_vars`, Antigravity 2, and Claude Code if installed), or pick an individual assistant target (`codex`, `antigravity`, `claude-code`, `cursor`, `workbuddy`, etc.):

```sh
# Orca (Codex + Antigravity 2 + Claude Code, auto right-split browser)
curl -fsSL https://raw.githubusercontent.com/PairCanvas/PairCanvas/main/install.sh | sh -s -- orca

# Codex
curl -fsSL https://raw.githubusercontent.com/PairCanvas/PairCanvas/main/install.sh | sh -s -- codex

# Antigravity 2
curl -fsSL https://raw.githubusercontent.com/PairCanvas/PairCanvas/main/install.sh | sh -s -- antigravity

# Claude Code
curl -fsSL https://raw.githubusercontent.com/PairCanvas/PairCanvas/main/install.sh | sh -s -- claude-code

# Cursor
curl -fsSL https://raw.githubusercontent.com/PairCanvas/PairCanvas/main/install.sh | sh -s -- cursor
```

### Or install from chat

Copy the entire line, including the GitHub link, into a desktop AI assistant that can run local commands:

```text
Please install PairCanvas in this assistant and verify that it works. https://github.com/PairCanvas/PairCanvas
```

One request for Orca, Codex, Antigravity 2, Claude Code, Cursor, WorkBuddy and 25+ more assistants. [Assistant directory](#assistant-directory) · [Setup instructions](#installation-instructions-for-assistants)

Once installed, start a new chat and say **Open PairCanvas**.

![Codex desktop example. A conversation on the left and two silver headphone finishes on the PairCanvas canvas on the right.](docs/preview/codex.jpg)

*Codex desktop example · The right image looks warmer. Mark the ear cup and ask your assistant to match the silver on the left.*

## What’s new in `v0.10.0-alpha.2`

Enterprise Space now uses macOS proxy settings and exceptions for registration, sign-in, verification and subsequent HTTPS requests. After changing the proxy, retry without restarting Orca. Verification codes are never resent automatically.

## Features

- **Pure Rust native engine (~7.2 MiB)** · Replaces the old 72 MiB Node bundle with Apple Developer ID signed native arm64 binaries (`paircanvasd`, `paircanvas-launcher`, `pc-cloudlink`). Zero Node dependency, instant startup, shared `vnext` local library across assistants on the same Mac.
- **Enterprise Space** · Collaborate with teammates and share approved visual assets directly inside PairCanvas (`https://space.paircanvas.com`), while keeping personal local originals private on your Mac.
- **Multi-format previews** · Inspect images, PSD layers (with real source-file truth), PDFs, videos, SVGs and interactive HTML files right on the canvas.
- **Immersive canvas & smooth navigation** · Distraction-free immersive mode, Space-key hand panning, crisp trackpad pinch-to-zoom, and clean context menus without floating toolbars blocking your artwork.
- **16 Agent v2 MCP tools** · Direct canvas reading, structured annotations, version stacks, visual snapshots and project organization over local stdio MCP.

## What you can do

- **Compare drafts** · Put multiple versions on one infinite canvas. Zoom in to compare color, typography and fine detail.
- **Work with your AI** · Circle a change, sketch a composition annotation, or right-click to send directly to your AI assistant. Use your existing AI plan — PairCanvas doesn’t charge per request.
- **Keep a project gallery** · Collect originals from different chats, search by filename or prompt, and keep every source file (including PSDs) intact in Finder.
- **Work locally or online** · Keep personal projects on your Mac and switch to Enterprise Space whenever you need team collaboration.

## Try these in chat

**Start a project**

> Open PairCanvas. Create a work called Poster in the Orbit project and open its gallery.

**Request a revision** · Paste your marked image or annotation code first.

> Enlarge the date I circled. Keep the typeface and colors. Save a new version in Orbit / Poster and keep the original.

**Continue in a new chat**

> Open Orbit / Poster in PairCanvas. Find the poster I marked final and show it next to the other draft. Reuse the existing canvas page.

![Animated PairCanvas workflow: filtering 6 drafts in Gallery, comparing side by side, circling an edit on Canvas, comparing the AI v2 revision, and marking it Final](docs/images/workflow.gif)

**[Follow the 5-minute walkthrough →](docs/tutorial.md)** · [Visual Feature Guide](docs/features.md) · [See the canvas](docs/images/canvas.jpg)

## Assistant directory

<details>
<summary>See all 32 supported assistants</summary>

Install one target at a time with `install.sh TARGET`. Local setup requires an Apple silicon Mac. All assistants on the same Mac share the same native `vnext` engine (`~/Library/Application Support/PairCanvas/vnext`).

| Assistant | Target | Setup |
|---|---|---|
| Orca (Codex + Antigravity + Claude Code) | `orca` | Shared Orca setup (`codex` + `antigravity` + optional `claude-code`) |
| Codex | `codex` | Native (`~/.codex/config.toml`) |
| WorkBuddy | `workbuddy` | User config (`~/.workbuddy/mcp.json`) |
| Claude Code | `claude-code` | Official CLI (`claude mcp add`) |
| Antigravity 2 | `antigravity` | User config (`~/.gemini/config/mcp_config.json`) |
| Claude Desktop | `claude-desktop` | User config |
| Cursor | `cursor` | User config |
| Gemini CLI | `gemini-cli` | User config |
| Kiro IDE / CLI | `kiro` | User config |
| GitHub Copilot CLI | `copilot-cli` | User config |
| VS Code · Copilot Global | `vscode` | User config |
| Qwen Code | `qwen-code` | User config |
| Kimi Code CLI | `kimi-cli` | User config |
| Qoder CLI | `qoder-cli` | User config |
| CodeBuddy CLI | `codebuddy-cli` | User config |
| OpenCode | `opencode` | User config |
| Zed | `zed` | User config |
| LM Studio | `lm-studio` | User config |
| Cline CLI | `cline-cli` | User config |
| Factory Droid | `droid` | User config |
| TRAE / TRAE CN | `trae` | Import JSON |
| Windsurf Cascade | `windsurf` | Import JSON |
| Devin Local | `devin` | Enter command and args |
| Cline extension | `cline` | Import JSON |
| Qoder IDE | `qoder` | Import JSON |
| CodeBuddy IDE | `codebuddy` | Import JSON |
| Cherry Studio | `cherry-studio` | Enter command and args |
| Chatbox Desktop | `chatbox` | Enter command and args |
| JetBrains AI Assistant | `jetbrains` | Import JSON |
| VS Code · Local | `vscode-local` | Import JSON |
| OpenClaw | `openclaw` | Import JSON |
| ChatGPT Web | `chatgpt` | Remote only |

For an unlisted desktop assistant, see [Local MCP](#local-mcp).

</details>

## Local MCP

<details>
<summary>Connect another desktop assistant over stdio</summary>

- **Antigravity 2** · `antigravity` registers PairCanvas in `~/.gemini/config/mcp_config.json`, shared across the app, IDE and CLI.
- **Custom `mcpServers` JSON** · Run `install.sh mcp --config "/absolute/path/to/mcp.json"` with a verified user config file under `$HOME`.
- **Manual setup** · Run `install.sh mcp` to install the shared native engine and print the `mcpServers.paircanvas` JSON without changing client files.

Refresh MCP servers and check that the assistant lists `open_paircanvas` and `list_canvases`.

</details>

## Manual installation, diagnostics & uninstall

<details>
<summary>Offline ZIP, health check (`doctor`) and clean uninstall</summary>

Universal Apple silicon release package for `v0.10.0-alpha.2` (~7.2 MiB):

- [PairCanvas-v0.10.0-alpha.2-mac-arm64.zip](https://github.com/PairCanvas/PairCanvas/releases/download/v0.10.0-alpha.2/PairCanvas-v0.10.0-alpha.2-mac-arm64.zip)
- [SHA256SUMS](SHA256SUMS)

**Offline install from local ZIP**

```sh
/bin/sh install.sh codex "/absolute/path/to/PairCanvas-v0.10.0-alpha.2-mac-arm64.zip"
```

**Verify installation (`doctor`)**

Checks Developer ID signatures, engine health, and runs a live 16-tool MCP probe (`list_canvases`):

```sh
curl -fsSL https://raw.githubusercontent.com/PairCanvas/PairCanvas/main/install.sh | sh -s -- doctor
```

**Uninstall (retains your local project library)**

```sh
curl -fsSL https://raw.githubusercontent.com/PairCanvas/PairCanvas/main/install.sh | sh -s -- uninstall
```

</details>

## License & third-party notices

Free for personal evaluation and internal company trials. All rights reserved. Resale and redistribution require written permission.

- [Trial license (`LICENSE.md`)](LICENSE.md)
- [Third-party software notices (`THIRD_PARTY_NOTICES.md`)](THIRD_PARTY_NOTICES.md)

## Installation instructions for assistants

<details>
<summary>Verify the installer digest and set up only the current assistant</summary>

For an explicit install request, match the current client in `installer.clients` in [release.json](release.json). Never infer the target from other installed apps. Ask only if the intent or target is unclear. Never report success without verification.

1. Confirm an Apple silicon Mac, a compatible assistant and the [trial terms](LICENSE.md). [install.sh](install.sh) uses only built-in macOS tools (zero Node dependency), verifies the pinned ZIP SHA-256, and verifies Apple Developer ID signatures (`H7BC6J5SQ4`) on all three binaries.
2. Download into a temporary folder, check the SHA-256 digest and inspect the script:

```sh
pc_dir="$(mktemp -d "${TMPDIR:-/tmp}/paircanvas.XXXXXXXX")" && echo "$pc_dir/install.sh" &&
  curl -q -fsSL --proto '=https' --proto-redir '=https' --retry 2 --max-time 60 \
    https://raw.githubusercontent.com/PairCanvas/PairCanvas/main/install.sh -o "$pc_dir/install.sh" &&
  (cd "$pc_dir" && printf '%s  install.sh\n' 'a0d0e0b608b265a6cbfe3c1b11a0a4aa7120e6084780e442f1f6781e93b05d48' | shasum -a 256 -c - && cat install.sh)
```

3. Run **one** matching command for the current assistant:

```sh
# Orca (Codex + Antigravity 2 + Claude Code)
/bin/sh "$pc_dir/install.sh" orca

# Codex
/bin/sh "$pc_dir/install.sh" codex

# Antigravity 2
/bin/sh "$pc_dir/install.sh" antigravity

# Claude Code
/bin/sh "$pc_dir/install.sh" claude-code

# Cursor
/bin/sh "$pc_dir/install.sh" cursor

# WorkBuddy
/bin/sh "$pc_dir/install.sh" workbuddy

# Other mcpServers clients
/bin/sh "$pc_dir/install.sh" mcp --config "${MCP_CONFIG:?Set the verified user MCP config path}"

# Print manual stdio JSON
/bin/sh "$pc_dir/install.sh" mcp
```

4. Optionally verify the installation with `/bin/sh "$pc_dir/install.sh" doctor` (confirms version `0.10.0-alpha.2`, Developer ID signatures, 16 MCP tools and `list_canvases`). After success, ask the user to reload MCP servers or start a new chat and say **Open PairCanvas**.

</details>
