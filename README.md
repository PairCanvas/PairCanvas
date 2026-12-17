# PairCanvas

**English** · [简体中文](README.zh-CN.md)　 | 　[First project](docs/tutorial.md) · [Downloads](https://github.com/Shengxiang-cn/PairCanvas-Plugins/releases/tag/v0.9.4-preview.4) · [Trial license](LICENSE.md)

A canvas for your AI assistant. Compare drafts side by side, circle what you want to change, and keep the originals and final picks in project folders on your Mac.

**Desktop AI assistants** · Apple silicon Mac · No PairCanvas account required

## Install from chat

Paste this into the desktop assistant you want to use. It needs permission to run local commands. Codex and WorkBuddy have native plugins. Other desktop assistants can use [local MCP](#local-mcp) if they can launch a stdio server.

```text
Please install PairCanvas in this assistant and verify that it works. https://github.com/Shengxiang-cn/PairCanvas-Plugins
```

Once the assistant confirms installation, start a new chat and say **Open PairCanvas**. Choose a dedicated folder in the Mac dialog. This preview can't switch the library folder later. Grant access only if you're comfortable giving this assistant read and write access to the **entire library**. Start with the sample images below.

**[Try it with two posters →](docs/tutorial.md)**　Choose **EN** or **中文** in the toolbar. Switch at any time without leaving your work.

![Two editions of an Orbit concert poster side by side on the PairCanvas canvas](docs/images/canvas.jpg)

## What you can do

| When you need to… | In PairCanvas |
| --- | --- |
| Collect drafts from different chats | Drop images into one gallery, paste from the clipboard, or connect an existing folder inside your library. |
| Compare a shortlist | Check the thumbnails and place the selected drafts on one canvas page. |
| Show your assistant an exact change | Circle a detail, copy the marked image and paste it into chat with your request. |
| Keep the winning version | Confirm a final pick in the gallery. Find a separate copy in Finder and keep both originals. |

[Follow the illustrated tutorial](docs/tutorial.md) · [Download a full ZIP](#manual-installation) · [Troubleshooting](#troubleshooting)

## Installation instructions for assistants

For an explicit install request, use the current assistant only. Choose its native plugin when available, otherwise use local MCP if supported. Do not infer the target from other apps on the machine. Ask only if the intent or target is unclear. If you have no local execution access, explain how to send the prompt above to the desktop app. Never report success without verification.

<details>
<summary>Verify the installer, run it for one host and check the result</summary>

1. Confirm an Apple silicon Mac, a compatible desktop assistant and the [trial terms](LICENSE.md). The [installer](install.sh) runs as the current user, checks the release ZIP against its pinned SHA-256 and uses the native plugin manager or prints a local MCP configuration. No separate Node, Git, administrator rights or startup service are needed.
2. Download to a temporary directory, verify the digest and inspect the script. With a local checkout, verify its root script against the same digest.

```sh
pc_dir="$(mktemp -d "${TMPDIR:-/tmp}/paircanvas.XXXXXXXX")" && echo "$pc_dir/install.sh" &&
  curl -q -fsSL --proto '=https' --proto-redir '=https' --retry 2 --max-time 60 \
    https://raw.githubusercontent.com/Shengxiang-cn/PairCanvas-Plugins/main/install.sh -o "$pc_dir/install.sh" &&
  (cd "$pc_dir" && printf '%s  install.sh\n' 'e8ec4412fa2700acbc08d1e5d57c66f4665c5a531a1e30d867402965dd6c0857' | shasum -a 256 -c - && cat install.sh)
```

3. Only after a successful check, run **one** command in the same shell. If commands run in separate shells, substitute the absolute script path printed above.

**Codex**

```sh
/bin/sh "$pc_dir/install.sh" codex
```

**WorkBuddy**

```sh
/bin/sh "$pc_dir/install.sh" workbuddy
```

**Other desktop assistants with local MCP support**

```sh
/bin/sh "$pc_dir/install.sh" mcp
```

Complete the [local MCP setup](#local-mcp) below. Use only one integration in this assistant.

4. Check the exit status, enabled version and startup probe. The installer lists tools and looks for `open_paircanvas` without opening the library. Preserve any conflicting source, older version or disabled entry. Leave approvals to the user. Stop if macOS blocks the preview. It has not been notarized by Apple.
5. After success, ask the user to start a new chat and say **Open PairCanvas**. Call `open_paircanvas` only when the tool is available and the user asks to open it. Never select a folder, import files or change projects during installation.

</details>

**Updating an older copy?** Save your work and disconnect all assistants. Update through your original source to `0.9.4-preview.4`. For an extracted ZIP, switch to the new source in the plugin manager. Restart the assistant and check its plugin panel. Keep your existing library folder and index.

## Local MCP

1. Verify the installer above and run its `mcp` command. It uses the shared runtime from the Codex ZIP. It does not require Codex or change any assistant settings. For offline use, append the quoted absolute path to that ZIP.
2. In the current assistant's MCP settings, add a local `stdio` server named `paircanvas`. Use the printed `mcpServers.paircanvas` fields `command` and `args`. Preserve spaces and argument order. If the client supports JSON, merge just this entry in its own format. Keep other servers intact. Check the source of any existing entry before making changes.
3. Reload the assistant and verify it lists `open_paircanvas`. A successful installer probe only confirms the server starts. If you cannot configure the client or verify the tool, say exactly which step remains. Clients that accept only remote URLs cannot use this integration.
4. To upgrade, disconnect the server and generate a fresh configuration with the new installer. Verify and update only this server's command and arguments. To disconnect permanently, remove its entry in the assistant. Keep your project folder.

## Manual installation

Download **one full ZIP** (about 72 MiB) for your desktop app. GitHub's automatic source archives do not include the runtime.

[Codex for Mac](https://github.com/Shengxiang-cn/PairCanvas-Plugins/releases/download/v0.9.4-preview.4/PairCanvas-codex-0.9.4-preview.4-mac-arm64.zip) · [WorkBuddy for Mac](https://github.com/Shengxiang-cn/PairCanvas-Plugins/releases/download/v0.9.4-preview.4/PairCanvas-workbuddy-0.9.4-preview.4-mac-arm64.zip) · [SHA256SUMS](SHA256SUMS)

- **Already have the ZIP?** Follow the verification steps above and append its quoted absolute path as the second argument, for example `/bin/sh "$pc_dir/install.sh" codex "/absolute/path/to/codex.zip"`. The installer still checks the ZIP.
- **Using the plugin manager?** Compare `shasum -a 256 "/path/to/file.zip"` with the matching checksum. Extract the ZIP to a permanent folder. Where local sources are supported, add the extracted folder as a local marketplace and install `paircanvas-studio`. Keep that folder in place.
- **Using a GitHub marketplace?** Add `https://github.com/Shengxiang-cn/PairCanvas-Plugins.git` once. In WorkBuddy, use the plus button in Plugins. In Codex, use the plugin CLI. Select `paircanvas-studio@paircanvas-preview`. This route downloads and verifies the runtime on first launch. On slow connections use the full ZIP instead. A browser-only ChatGPT chat has not been verified for local installation.

## Troubleshooting

| What you see | What to do |
| --- | --- |
| `installed and enabled` | Start a fresh chat and ask to open PairCanvas. The plugin is `0.9.4-preview.4`. Its bundled engine reports `independent-design-canvas 0.9.4-preview.4`. |
| `Resuming from GitHub` | Let the download finish. If it stops, retry the same command or supply the full ZIP. |
| `SHA-256 mismatch` | Stop. Download the matching ZIP again and verify it before continuing. |
| A conflicting marketplace, disabled plugin or Mac security warning | Keep the existing settings. Check the host's plugin panel and the exact error. Do not bypass system protections. |

## Your files and the trial

PairCanvas does not automatically upload this library to a website or company space. Each assistant connection requires approval. The model provider may process content the assistant reads. Use non-sensitive samples while testing.

The local workspace closes when the last plugin disconnects. You can disable or remove the plugin in your assistant. Originals, the local index and downloaded files remain. If you used the script, keep the active marketplace under `~/Library/Application Support/PairCanvas/Installers/`. This preview does not track external renames or restore projects across devices.

Free for personal trials and internal company trials. Copyright reserved. Resale and redistribution require written permission. See the [license](LICENSE.md). For [support](https://github.com/Shengxiang-cn/PairCanvas-Plugins/issues), share your macOS version, assistant version and steps to reproduce. Omit private images, credentials and account details.
