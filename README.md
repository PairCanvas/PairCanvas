# PairCanvas

**Your AI canvas, anywhere**

**English** · [简体中文](README.zh-CN.md)　 [5-Minute Walkthrough](docs/tutorial.md) · [Feature Guide](docs/features.md) · [Website](https://paircanvas.com/) · [Downloads](https://github.com/PairCanvas/PairCanvas/releases/tag/v0.9.6)

**Install from chat** · Apple silicon Mac · No PairCanvas account required

Copy the entire line, including the GitHub link, into a desktop AI assistant that can run local commands.

```text
Please install PairCanvas in this assistant and verify that it works. https://github.com/PairCanvas/PairCanvas
```

One request for Codex, Claude Code, Cursor, WorkBuddy, Antigravity 2 and more. [Assistant directory](#assistant-directory) · [Setup instructions](#installation-instructions-for-assistants)

Once installed, start a new chat and say **Open PairCanvas**. [Choose a project folder](docs/tutorial.md) when your Mac asks.

![Codex desktop example. A conversation on the left and two silver headphone finishes on the PairCanvas canvas on the right.](docs/preview/codex.jpg)

*Codex desktop example · The right image looks warmer. Mark the ear cup and ask your assistant to match the silver on the left.*

## What you can do

- **Compare drafts** · Put two versions on one canvas. Zoom in to compare color, type and detail.
- **Work with your AI** · Circle a change and paste the marked image into chat. Use your existing AI plan. PairCanvas doesn’t charge per request.
- **Keep a project gallery** · Collect images from different chats, search by filename or saved prompt, and keep a separate copy of the final pick in Finder.
- **Work locally or online** · Keep originals on your Mac. Use the web app to share approved assets with a team.

## Try these in chat

**Start a project**

> Open PairCanvas. Create a work called Poster in the Orbit project and open its gallery.

**Request a revision** · Paste your marked image first.

> Enlarge the date I circled. Keep the typeface and colors. Save a new version in Orbit / Poster and keep the original.

**Continue in a new chat**

> Open Orbit / Poster in PairCanvas. Find the poster I marked final and show it next to the other draft. Reuse the existing canvas page.

![Animated PairCanvas workflow: filtering 6 drafts in Gallery, comparing side by side, circling an edit on Canvas, comparing the AI v2 revision, and marking it Final](docs/images/workflow.gif)

**[Follow the 5-minute walkthrough →](docs/tutorial.md)** · [Visual Feature Guide](docs/features.md) · [See the canvas](docs/images/canvas.jpg)

## Where to work

**On your Mac** · Codex and WorkBuddy have native plugins. Other desktop assistants can use [local MCP](#local-mcp) if they can launch a stdio server. Use a dedicated folder. Each approved connection can read and edit the **entire plugin library**. This preview remembers your first folder and cannot switch roots.

**Separate libraries** · Choose a different folder for each assistant. Keep the installer’s profile argument when entering settings manually. For a custom stdio client, use a unique argument such as `--profile=my-editor` after `mcp`. To keep a pre-0.9.6 library, disconnect the old version, select its original root in the intended assistant and confirm the assignment once. The index stays in place. Other assistants need their own folders. Use **Import copy** to transfer a work explicitly.

**In a browser** · [Sign in to PairCanvas](https://paircanvas.com/app) to work without installing a plugin or to share assets in a company space. This also works for people without an Apple silicon Mac. A browser-only chat cannot install local software. Marking a local image final does not publish it to your team.

## Assistant directory

<details>
<summary>See how each assistant connects</summary>

Send the single request above to your current assistant. The target names are for setup. Connect one client at a time. Local setup requires an Apple silicon Mac and permission to run local commands.

| Assistant | Target | Setup |
|---|---|---|
| Codex | `codex` | Native plugin |
| WorkBuddy | `workbuddy` | Native plugin |
| Claude Code | `claude-code` | Official CLI |
| Antigravity 2 | `antigravity` | User config |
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

- **User config** · Use only the default user profile and plain JSON. Preserve custom paths, comments and existing services. Antigravity 2 shares one profile across its apps. VS Code Copilot Global shares a user file with Copilot CLI. Check existing entries first. For the older VS Code Local harness use `vscode-local`.
- **Official CLI** · Claude Code uses `claude mcp add` when available. Otherwise the installer prints settings for manual setup. Claude Desktop uses a separate profile.
- **Import or enter fields** · Finish in the current client’s MCP settings. Merge only the `paircanvas` entry or enter `command` and `args` separately, preserving spaces and order. The installer leaves client settings untouched.
- **Remote only** · ChatGPT on the web cannot launch a local stdio command. You can use the [PairCanvas web app](https://paircanvas.com/app) separately. A registered entry still needs to load in the client. Check its tool list before use.

For an unlisted desktop assistant, see [local MCP](#local-mcp).

</details>

## Local MCP

<details>
<summary>Connect another desktop assistant over stdio</summary>

[Verify the installer](#installation-instructions-for-assistants) first. Both ZIPs contain the same engine. MCP uses the runtime from the Codex ZIP. You don’t need Codex or a path to `start.sh`.

- **Antigravity 2** · The `antigravity` target registers PairCanvas in `~/.gemini/config/mcp_config.json`, shared by the app, IDE and CLI. For a different profile, confirm the active path in MCP Servers first.
- **Other assistants** · If the current client uses `mcpServers`, use `mcp --config` with its verified user config path. Choose a standard JSON file in an existing directory under your home folder. Its name must contain `mcp` or be `claude_desktop_config.json`. Existing settings must use `mcpServers`. If unsure, use the next option.
- **Manual setup** · Run `mcp` alone to print settings without changing client files. Use the client’s own MCP settings or CLI to add a local `stdio` server called `paircanvas`. Copy `command` and `args` from `mcpServers.paircanvas`, preserving spaces and argument order. If your client only accepts remote URLs, try the [web app](https://paircanvas.com/app) separately.

Refresh MCP servers and check that the assistant lists `open_paircanvas`. In Antigravity, look under **Customizations → Installed → MCP Servers**. You can restart just the `paircanvas` server. The installer’s probe only confirms that the server starts.

To update, disconnect this server, run the new installer in `mcp` mode and verify the source before replacing just its command and arguments. To uninstall, remove the entry. Keep your project folder.

</details>

## Manual installation

<details>
<summary>Download a full ZIP, install offline or use the plugin manager</summary>

Choose one full package for `0.9.6`, about 72 MiB. The automatic GitHub source archives omit the runtime.

[Codex or local MCP](https://github.com/PairCanvas/PairCanvas/releases/download/v0.9.6/PairCanvas-codex-0.9.6-mac-arm64.zip) · [WorkBuddy](https://github.com/PairCanvas/PairCanvas/releases/download/v0.9.6/PairCanvas-workbuddy-0.9.6-mac-arm64.zip) · [SHA256SUMS](SHA256SUMS)

- **Local ZIP** · Verify [install.sh](install.sh) using the instructions below. Append the quoted absolute path to the matching command, for example `/bin/sh "$pc_dir/install.sh" mcp "/absolute/path/to/codex.zip"`. Save the installer, checksum and ZIP in advance for offline setup.
- **Local marketplace** · Compare `shasum -a 256 "/path/to/file.zip"` with the matching checksum. Extract the ZIP to a permanent folder, add it as a local marketplace where supported and enable `paircanvas-studio`.
- **GitHub marketplace** · In WorkBuddy use **Plugins → +**. In Codex use the plugin CLI. Add `https://github.com/PairCanvas/PairCanvas.git` once and select `paircanvas-studio@paircanvas-preview`. First launch downloads and checks the runtime.

</details>

## Troubleshooting

<details>
<summary>Files, privacy, updates and common installation messages</summary>

**Where are my files?** PairCanvas does not automatically upload your local library. Your AI provider may process what the assistant reads. Use non-sensitive samples. The workspace closes when the last assistant disconnects. This preview does not track external renames or restore projects across devices.

**How do I update or remove it?** Save your work, disconnect all assistants, update through your original source and confirm `0.9.6` after restarting. For an extracted ZIP, switch to the new folder in the plugin manager. To remove the plugin, disable or uninstall it there. Keep your library and local index. While using a script installation, keep its files under `~/Library/Application Support/PairCanvas/Installers/`.

- `installed and enabled` · Start a new chat and ask to open PairCanvas.
- `Resuming from GitHub` · Wait or retry the same command. A full ZIP also works.
- `SHA-256 mismatch` · Stop and download the matching ZIP again.
- A conflict, disabled entry or security warning · Preserve existing settings. This preview is not notarized by Apple. Stop if macOS blocks it and keep system protections enabled.

[Report an issue](https://github.com/PairCanvas/PairCanvas/issues) with your macOS version, assistant version and steps to reproduce. Omit private images and credentials.

</details>

Free for personal and internal company trials. All rights reserved. Resale and redistribution require written permission. [Trial license](LICENSE.md)

## Installation instructions for assistants

<details>
<summary>Verify the installer and set up only the current assistant</summary>

For an explicit install request, match the current client and edition in `installer.clients` in [release.json](release.json). The `assets` list names downloads, not supported clients. Use `antigravity` for Antigravity 2, a native plugin for Codex or WorkBuddy, or local MCP for other compatible clients. Never infer the target from other installed apps. Ask only if the intent or target is unclear. Without local command access, explain how to use the prompt in a desktop assistant. Never report success without verification.

1. Confirm an Apple silicon Mac, a compatible assistant and the [trial terms](LICENSE.md). The [installer](install.sh) runs as the current user and checks the pinned ZIP digest. No separate Node, Git, admin rights or startup service are needed.
2. Download into a temporary folder, check the digest and inspect the script. Verify a local checkout against the same digest.

```sh
pc_dir="$(mktemp -d "${TMPDIR:-/tmp}/paircanvas.XXXXXXXX")" && echo "$pc_dir/install.sh" &&
  curl -q -fsSL --proto '=https' --proto-redir '=https' --retry 2 --max-time 60 \
    https://raw.githubusercontent.com/PairCanvas/PairCanvas/main/install.sh -o "$pc_dir/install.sh" &&
  (cd "$pc_dir" && printf '%s  install.sh\n' '885ae37f02e4f8630e05ca6f0ee5b9558341a71dd9c831b705a0c044ba056693' | shasum -a 256 -c - && cat install.sh)
```

3. Only after verification, run **one** matching command in the same shell. For separate shells use the absolute script path printed above.

Use `/bin/sh "$pc_dir/install.sh" --list` to view targets offline. Run `/bin/sh "$pc_dir/install.sh" TARGET` with the current assistant’s exact target, such as `cursor`, `claude-code`, `gemini-cli` or `trae`. For `import`, finish by adding the returned settings. A `remote` target stops before downloading. For custom profiles use the general setup below.

**Codex**

```sh
/bin/sh "$pc_dir/install.sh" codex
```

**WorkBuddy**

```sh
/bin/sh "$pc_dir/install.sh" workbuddy
```

**Antigravity 2** · Use only for the shared config above. For legacy or custom profiles use one of the general options below.

```sh
/bin/sh "$pc_dir/install.sh" antigravity
```

**Other `mcpServers` clients** · Set `MCP_CONFIG` to the absolute user config path confirmed by the current assistant. Never guess a path or write into a project repository.

```sh
/bin/sh "$pc_dir/install.sh" mcp --config "${MCP_CONFIG:?Set the verified user MCP config path}"
```

**Other local stdio clients** · Print settings, then register through the current client’s interface.

```sh
/bin/sh "$pc_dir/install.sh" mcp
```

**Verification**

`Registered` confirms a config entry only. If the current session cannot see the tools yet, report that a refresh is pending. Check the exit status, version `0.9.6` and startup probe. For native plugins verify the enabled entry. For other clients complete [local MCP setup](#local-mcp) and verify the client lists `open_paircanvas`. Report any remaining steps. Keep conflicting sources, older versions and disabled entries intact. Stop if macOS blocks the installation.

After success, ask the user to start a new chat and say **Open PairCanvas**. Only call `open_paircanvas` when available and requested. Never approve access, choose a folder, import files or change projects during installation.

</details>
