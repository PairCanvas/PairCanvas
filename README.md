# PairCanvas

**Your AI canvas, anywhere**

**English** · [简体中文](README.zh-CN.md)　 [Tutorial](docs/tutorial.md) · [Website](https://paircanvas.com/) · [Downloads](https://github.com/Shengxiang-cn/PairCanvas-Plugins/releases/tag/v0.9.4-preview.4)

**Install from chat** · Apple silicon Mac · No PairCanvas account required

Copy the entire line, including the GitHub link, into a desktop AI assistant that can run local commands.

```text
Please install PairCanvas in this assistant and verify that it works. https://github.com/Shengxiang-cn/PairCanvas-Plugins
```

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

**[Try it with two concert posters →](docs/tutorial.md)** · [See the canvas](docs/images/canvas.jpg)

## Where to work

**On your Mac** · Codex and WorkBuddy have native plugins. Other desktop assistants can use [local MCP](#local-mcp) if they can launch a stdio server. Use a dedicated folder. Each approved connection can read and edit the **entire plugin library**. This preview remembers your first folder and cannot switch roots.

**In a browser** · [Sign in to PairCanvas](https://paircanvas.com/app) to work without installing a plugin or to share assets in a company space. This also works for people without an Apple silicon Mac. A browser-only chat cannot install local software. Marking a local image final does not publish it to your team.

## Local MCP

<details>
<summary>Connect another desktop assistant over stdio</summary>

1. Follow [installation instructions for assistants](#installation-instructions-for-assistants) and use the `mcp` command. It takes the shared runtime from the Codex ZIP without requiring Codex or changing any client settings.
2. Add a local `stdio` server named `paircanvas` to this assistant. Under `mcpServers.paircanvas` in the output, copy `command` and `args` into the corresponding fields. Preserve spaces and argument order. If your client uses JSON, merge only this entry in its format. Check the source of an existing entry before changing it.
3. Reload the assistant and verify it lists `open_paircanvas`. A successful installer check only confirms the server starts. If your client accepts only remote URLs, use the [web app](https://paircanvas.com/app).

To update, disconnect this server and use the new installer to generate fresh paths. Verify and change only its command and arguments. To disconnect permanently, remove its entry.

</details>

## Manual installation

<details>
<summary>Download a full ZIP, install offline or use the plugin manager</summary>

Choose one full package for `0.9.4-preview.4`, about 72 MiB. The automatic GitHub source archives omit the runtime.

[Codex or local MCP](https://github.com/Shengxiang-cn/PairCanvas-Plugins/releases/download/v0.9.4-preview.4/PairCanvas-codex-0.9.4-preview.4-mac-arm64.zip) · [WorkBuddy](https://github.com/Shengxiang-cn/PairCanvas-Plugins/releases/download/v0.9.4-preview.4/PairCanvas-workbuddy-0.9.4-preview.4-mac-arm64.zip) · [SHA256SUMS](SHA256SUMS)

- **Local ZIP** · Verify [install.sh](install.sh) using the instructions below. Append the quoted absolute path to the matching command, for example `/bin/sh "$pc_dir/install.sh" mcp "/absolute/path/to/codex.zip"`. Save the installer, checksum and ZIP in advance for offline setup.
- **Local marketplace** · Compare `shasum -a 256 "/path/to/file.zip"` with the matching checksum. Extract the ZIP to a permanent folder, add it as a local marketplace where supported and enable `paircanvas-studio`.
- **GitHub marketplace** · In WorkBuddy use **Plugins → +**. In Codex use the plugin CLI. Add `https://github.com/Shengxiang-cn/PairCanvas-Plugins.git` once and select `paircanvas-studio@paircanvas-preview`. First launch downloads and checks the runtime.

</details>

## Troubleshooting

<details>
<summary>Files, privacy, updates and common installation messages</summary>

**Where are my files?** PairCanvas does not automatically upload your local library. Your AI provider may process what the assistant reads. Use non-sensitive samples. The workspace closes when the last assistant disconnects. This preview does not track external renames or restore projects across devices.

**How do I update or remove it?** Save your work, disconnect all assistants, update through your original source and confirm `0.9.4-preview.4` after restarting. For an extracted ZIP, switch to the new folder in the plugin manager. To remove the plugin, disable or uninstall it there. Keep your library and local index. While using a script installation, keep its files under `~/Library/Application Support/PairCanvas/Installers/`.

- `installed and enabled` · Start a new chat and ask to open PairCanvas.
- `Resuming from GitHub` · Wait or retry the same command. A full ZIP also works.
- `SHA-256 mismatch` · Stop and download the matching ZIP again.
- A conflict, disabled entry or security warning · Preserve existing settings. This preview is not notarized by Apple. Stop if macOS blocks it and keep system protections enabled.

[Report an issue](https://github.com/Shengxiang-cn/PairCanvas-Plugins/issues) with your macOS version, assistant version and steps to reproduce. Omit private images and credentials.

</details>

Free for personal and internal company trials. All rights reserved. Resale and redistribution require written permission. [Trial license](LICENSE.md)

## Installation instructions for assistants

<details>
<summary>Verify the installer and set up only the current assistant</summary>

For an explicit request, use the current assistant's native plugin if available, otherwise use local MCP if supported. Never infer the target from other installed apps. Ask only if the intent or target is unclear. Without local command access, explain how to use the prompt in a desktop assistant. Never report success without verification.

1. Confirm an Apple silicon Mac, a compatible assistant and the [trial terms](LICENSE.md). The [installer](install.sh) runs as the current user and checks the pinned ZIP digest. No separate Node, Git, admin rights or startup service are needed.
2. Download into a temporary folder, check the digest and inspect the script. Verify a local checkout against the same digest.

```sh
pc_dir="$(mktemp -d "${TMPDIR:-/tmp}/paircanvas.XXXXXXXX")" && echo "$pc_dir/install.sh" &&
  curl -q -fsSL --proto '=https' --proto-redir '=https' --retry 2 --max-time 60 \
    https://raw.githubusercontent.com/Shengxiang-cn/PairCanvas-Plugins/main/install.sh -o "$pc_dir/install.sh" &&
  (cd "$pc_dir" && printf '%s  install.sh\n' 'e8ec4412fa2700acbc08d1e5d57c66f4665c5a531a1e30d867402965dd6c0857' | shasum -a 256 -c - && cat install.sh)
```

3. Only after verification, run **one** matching command in the same shell. For separate shells use the absolute script path printed above.

**Codex**

```sh
/bin/sh "$pc_dir/install.sh" codex
```

**WorkBuddy**

```sh
/bin/sh "$pc_dir/install.sh" workbuddy
```

**Other compatible desktop assistants**

```sh
/bin/sh "$pc_dir/install.sh" mcp
```

**Verification**

Check the exit status, version `0.9.4-preview.4` and startup probe. For native plugins verify the enabled entry. For other clients complete [local MCP setup](#local-mcp) and verify the client lists `open_paircanvas`. Report any remaining steps. Keep conflicting sources, older versions and disabled entries intact. Stop if macOS blocks the installation.

After success, ask the user to start a new chat and say **Open PairCanvas**. Only call `open_paircanvas` when available and requested. Never approve access, choose a folder, import files or change projects during installation.

</details>
