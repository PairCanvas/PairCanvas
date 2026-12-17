#!/bin/sh
# PairCanvas • Run only for the assistant the user asked to install into.
set -eu
umask 077
fail() { printf '%s\n' "$1" >&2; exit 1; }
unset CDPATH NODE_OPTIONS NODE_PATH
codex_path=""
if [ "${1:-}" = codex ]; then codex_path=$(command -v codex || true); fi
export PATH=/usr/bin:/bin
[ "$(uname -s)/$(uname -m)" = Darwin/arm64 ] || fail 'An Apple silicon Mac and a native arm64 session are required.'
[ "$(id -u)" != 0 ] || fail 'Run as your regular Mac user. Administrator privileges are unnecessary.'
case "$HOME" in /*) ;; *) fail 'Missing home directory.';; esac
[ "$#" = 1 ] || [ "$#" = 2 ] || fail 'Usage: /bin/sh install.sh {codex|workbuddy|mcp} [absolute ZIP path]'
host=$1
archive_host=$host
case "$host" in
  mcp)
    # The two release ZIPs share a runtime. No plugin manager is used here.
    archive_host=codex
    expected='1bdd5be014853d90905d9f497c14b0fcb144fea598782894952a9538117494fb'
    cli=''
    ;;
  codex)
    expected='1bdd5be014853d90905d9f497c14b0fcb144fea598782894952a9538117494fb'
    cli=/Applications/ChatGPT.app/Contents/Resources/codex-cli/bin/codex
    if [ ! -x "$cli" ]; then cli=/Applications/Codex.app/Contents/Resources/codex; fi
    if [ ! -x "$cli" ]; then cli="$codex_path"; fi
    case "$cli" in /*) [ -x "$cli" ] || fail 'Install Codex desktop first.';; *) fail 'Install Codex desktop or its official CLI first.';; esac
    ;;
  workbuddy)
    expected='75b6ce15458fcaa03d414dca10e4887c8af43cce8b9e8f92e12d2ed296e40908'
    cli=/Applications/WorkBuddy.app/Contents/Resources/app.asar.unpacked/cli/dist/codebuddy-lite-wb.mjs
    [ -f "$cli" ] || fail 'WorkBuddy desktop was not found. Try installing from the Plugins panel.'
    ;;
  *) fail 'Expected codex, workbuddy or mcp.';;
esac
version='0.9.4-preview.4'
url='https://github.com/Shengxiang-cn/PairCanvas-Plugins/releases/download/v0.9.4-preview.4/'"PairCanvas-$archive_host-$version-mac-arm64.zip"
base="$HOME/Library/Application Support/PairCanvas"
dir="$base/Installers/$host-$version"
for part in "$base" "$base/Installers" "$dir"; do
  [ ! -L "$part" ] || fail 'Installation stopped because a path is a symbolic link.'
  mkdir -p "$part"
  [ "$(stat -f '%u' "$part")" = "$(id -u)" ] || fail 'Check the owner of the installation folder.'
done
tmp=$(mktemp -d "$dir/.stage.XXXXXXXX")
partial="$dir/release.partial"
downloading=no
cleanup() {
  if [ "$downloading" = yes ] && [ -s "$tmp/download.zip" ] && [ ! -e "$partial" ] && [ ! -L "$partial" ]; then
    mv -n "$tmp/download.zip" "$partial" || true
  fi
  rm -rf "$tmp"
}
trap cleanup EXIT
trap 'exit 1' INT HUP TERM
zip="$dir/release.zip"
[ ! -L "$zip" ] || fail 'Unexpected cache path.'
if [ "$#" = 2 ]; then
  [ -f "$2" ] || fail 'ZIP file not found.'
  cp "$2" "$tmp/download.zip"
elif [ ! -f "$zip" ]; then
  echo "Downloading the $host package from GitHub (about 72 MiB)…" >&2
  [ ! -L "$partial" ] || fail 'Unexpected partial download path.'
  if [ -f "$partial" ]; then
    [ "$(stat -f '%l' "$partial")" = 1 ] || fail 'Stopped. The partial download has multiple hard links.'
    mv "$partial" "$tmp/download.zip"
  fi
  downloading=yes
  attempt=1
  while :; do
    if [ -s "$tmp/download.zip" ]; then
      echo "Received $(stat -f '%z' "$tmp/download.zip") bytes. Resuming from GitHub…" >&2
    fi
    status=0
    http=$(curl -q -fsSL --proto '=https' --proto-redir '=https' --continue-at - \
      --speed-limit 49152 --speed-time 20 --max-time 300 --connect-timeout 15 \
      --max-filesize 104857600 --write-out '%{http_code}' -o "$tmp/download.zip" "$url") || status=$?
    if [ "$http" = 416 ]; then
      # A prior transfer may have finished just before the connection dropped.
      if [ -f "$tmp/download.zip" ] && [ "$(shasum -a 256 < "$tmp/download.zip" | cut -d' ' -f1)" = "$expected" ]; then break; fi
      echo 'Invalid partial download. Starting over…' >&2
      status=33
    fi
    case "$status" in
      0) break ;;
      33|36) : > "$tmp/download.zip" ;; # Server does not support ranges
      5|6|7|16|18|22|28|35|52|55|56|92) ;;
      *) downloading=no; fail 'Download failed. Check the network and free disk space.' ;;
    esac
    [ "$attempt" -lt 4 ] || fail "Interrupted. Retry to resume or pass the downloaded ZIP as the second argument. $url"
    echo 'Slow or interrupted connection. Retrying…' >&2
    sleep "$attempt"
    attempt=$((attempt + 1))
  done
  downloading=no
fi
if [ -f "$tmp/download.zip" ]; then
  input="$tmp/download.zip"
else
  input="$zip"
fi
[ "$(shasum -a 256 < "$input" | cut -d' ' -f1)" = "$expected" ] || fail "SHA-256 mismatch. Stopped. Download the matching ZIP again. $url"
echo 'Package verified. Checking plugin status…' >&2
ditto -x -k "$input" "$tmp/verified"
node="$tmp/verified/plugins/paircanvas-studio/runtime/node/bin/node"
[ -x "$node" ] || fail 'Bundled Node runtime missing.'
[ ! -L "$dir/install.lock" ] || fail 'Unexpected lock path.'
cd "$tmp"
# Only the verified archive supplies the runtime. The host still owns its configuration.
lockf -k -t 180 "$dir/install.lock" "$node" --input-type=module - "$host" "$cli" "$dir" "$version" <<'PAIR_CANVAS_JS'
// Bundled into install.sh. Never read credentials or edit assistant settings.
import { spawnSync } from "node:child_process";
import { existsSync, lstatSync, renameSync } from "node:fs";
import { homedir } from "node:os";
import { join } from "node:path";

const [host, cli, dir, version] = process.argv.slice(2);
const codex = host === "codex";
const market = "paircanvas-preview";
const id = "paircanvas-studio@" + market;
const root = join(dir, "market");

function stop(message) {
  console.error(message);
  process.exit(1);
}
let node = process.execPath;
function plugin(...args) {
  const result = spawnSync(
    codex ? cli : node,
    [...(codex ? [] : [cli]), "plugin", ...args],
    { encoding: "utf8", timeout: 90000, maxBuffer: 4 * 1024 * 1024 },
  );
  if (result.status !== 0) {
    stop(
      host +
        " could not complete " +
        args.join(" ") +
        ". Check the plugin panel, host version and permissions. Keep system protections enabled.",
    );
  }
  return result.stdout;
}
function list(type) {
  const isMarket = type === "marketplaces";
  const output = plugin(
    ...(isMarket ? ["marketplace"] : []),
    "list",
    ...(codex || !isMarket ? ["--json"] : []),
  );
  try {
    const data = JSON.parse(output);
    const rows = codex ? data[type] : data;
    if (Array.isArray(rows)) return rows;
  } catch {}
  stop(
    "Could not verify " +
      host +
      " plugin status. Check the plugin panel before trying again.",
  );
}
function installed() {
  return list("installed").find(
    (row) => (codex ? row.pluginId : row.id) === id,
  );
}
function verifyMarket() {
  const record = list("marketplaces").find((item) => item.name === market);
  if (!record) return false;
  const same = codex
    ? record.marketplaceSource?.sourceType === "local" && record.root === root
    : record.type === "directory" &&
      record.description === "Marketplace from " + root;
  if (!same)
    stop(
      "An existing paircanvas-preview marketplace has a different source. Existing settings were preserved. Review the source before upgrading.",
    );
  return true;
}
function verifyFiles(source, target) {
  if (!lstatSync(target, { throwIfNoEntry: false })?.isDirectory())
    stop(
      "Plugin directory missing. Check the installation path in your assistant.",
    );
  const special = spawnSync(
    "/usr/bin/find",
    [target, "!", "-type", "f", "!", "-type", "d", "-print"],
    { encoding: "utf8" },
  );
  if (
    special.status !== 0 ||
    special.stdout !== "" ||
    spawnSync("/usr/bin/diff", ["-qr", source, target]).status !== 0
  )
    stop("Files differ from this release. Originals preserved.");
}

// Only discover tools. Opening the library requires a separate user action.
function checkTools(row) {
  const target = codex
    ? join(
        process.env.CODEX_HOME || join(homedir(), ".codex"),
        "plugins/cache",
        market,
        "paircanvas-studio",
        version,
      )
    : row.installPath;
  if (!target?.startsWith("/"))
    stop("Plugin cache missing. Check the installation in your assistant.");
  verifyFiles(join(root, "plugins/paircanvas-studio"), target);
  probeRuntime(target);
}
function probeRuntime(target) {
  const spec = {
    command: join(target, "runtime/node/bin/node"),
    args: [join(target, "runtime/server/main.mjs"), host],
  };
  const messages = [
    {
      id: 1,
      method: "initialize",
      params: {
        protocolVersion: "2025-06-18",
        capabilities: {},
        clientInfo: { name: "paircanvas-install", version },
      },
    },
    { method: "notifications/initialized" },
    { id: 2, method: "tools/list", params: {} },
  ];
  const probe = spawnSync(spec.command, spec.args, {
    cwd: target,
    timeout: 20000,
    encoding: "utf8",
    env: { HOME: homedir(), PATH: "/usr/bin:/bin" },
    input:
      messages
        .map((message) => JSON.stringify({ jsonrpc: "2.0", ...message }))
        .join("\n") + "\n",
  });
  if (probe.status === 0) {
    try {
      const results = probe.stdout
        .trim()
        .split("\n")
        .map((line) => JSON.parse(line));
      const tools = results.find((r) => r.id === 2)?.result?.tools;
      if (
        results.find((r) => r.id === 1)?.result?.serverInfo?.version ===
          version &&
        tools?.some((tool) => tool.name === "open_paircanvas")
      ) {
        console.error(
          "Startup verified. Found " +
            tools.length +
            " tools including open_paircanvas.",
        );
        return spec;
      }
    } catch {}
  }
  stop(
    "The startup check failed. Check host and system warnings. Do not bypass security controls.",
  );
}
function confirm(row) {
  if (
    !row ||
    row.enabled !== true ||
    row.version !== version ||
    (codex ? row.installed !== true : row.scope !== "user")
  ) {
    stop(
      "Could not confirm this version is enabled for the current user. Existing settings were preserved.",
    );
  }
  checkTools(row);
  console.log(
    host +
      " installed and enabled " +
      id +
      " " +
      version +
      ". Start a new chat and say “Open PairCanvas”. Choose and approve your dedicated folder yourself.",
  );
}
function stage() {
  if (existsSync("download.zip"))
    renameSync("download.zip", join(dir, "release.zip"));
  if (lstatSync(root, { throwIfNoEntry: false })) {
    verifyFiles("verified", root);
  } else {
    renameSync("verified", root);
    node = join(root, "plugins/paircanvas-studio/runtime/node/bin/node");
  }
}
if (host === "mcp") {
  stage();
  const spec = probeRuntime(join(root, "plugins/paircanvas-studio"));
  console.error(
    "Local server ready. Add this stdio server to the current assistant and verify open_paircanvas there. No client settings were changed.",
  );
  console.log(JSON.stringify({ mcpServers: { paircanvas: spec } }, null, 2));
} else {
  const previous = installed();
  if (previous) {
    if (!verifyMarket())
      stop(
        "Found a plugin with this name. Existing settings were preserved. Check the marketplace source.",
      );
    verifyFiles("verified", root);
    confirm(previous);
  } else {
    const known = verifyMarket();
    stage();
    if (!known) {
      plugin("marketplace", "add", root);
      if (!verifyMarket()) stop("Could not verify the registered marketplace.");
    }
    console.log("Installing " + id + "…");
    if (codex) plugin("add", id);
    else plugin("install", id, "--scope", "user");
    let result = installed();
    if (
      !codex &&
      result?.scope === "user" &&
      result.version === version &&
      result.enabled === false
    ) {
      plugin("enable", id);
      result = installed();
    }
    confirm(result);
  }
}
PAIR_CANVAS_JS
