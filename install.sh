#!/bin/sh
# PairCanvas • Run only for the assistant the user asked to install into.
set -eu
umask 077
fail() { printf '%s\n' "$1" >&2; exit 1; }
unset CDPATH NODE_OPTIONS NODE_PATH
if [ "$#" = 1 ] && { [ "$1" = --help ] || [ "$1" = --list ]; }; then
  echo 'Usage: /bin/sh install.sh TARGET [absolute ZIP path]'
  echo 'Select the current assistant only. Import targets print settings and require a client step.'
  /bin/cat <<'PAIR_CANVAS_TARGETS'
codex               native      Codex
workbuddy           native      WorkBuddy
claude-code         cli         Claude Code
antigravity         register    Antigravity 2
claude-desktop      register    Claude Desktop
cursor              register    Cursor
gemini-cli          register    Gemini CLI
kiro                register    Kiro IDE / CLI
copilot-cli         register    GitHub Copilot CLI
vscode              register    VS Code · Copilot Global
qwen-code           register    Qwen Code
kimi-cli            register    Kimi Code CLI
qoder-cli           register    Qoder CLI
codebuddy-cli       register    CodeBuddy CLI
opencode            register    OpenCode
zed                 register    Zed
lm-studio           register    LM Studio
cline-cli           register    Cline CLI
droid               register    Factory Droid
trae                import      TRAE / TRAE CN
windsurf            import      Windsurf Cascade
devin               import      Devin Local
cline               import      Cline extension
qoder               import      Qoder IDE
codebuddy           import      CodeBuddy IDE
cherry-studio       import      Cherry Studio
chatbox             import      Chatbox Desktop
jetbrains           import      JetBrains AI Assistant
vscode-local        import      VS Code · Local
openclaw            import      OpenClaw
chatgpt             remote      ChatGPT Web
PAIR_CANVAS_TARGETS
  echo 'Antigravity 2 uses its shared user MCP config. The mcp target prints stdio JSON without writing client settings.'
  echo 'For another compatible mcpServers client: /bin/sh install.sh mcp --config "/absolute/path/to/mcp.json" [absolute ZIP path]'
  exit 0
fi
codex_path=""
if [ "${1:-}" = codex ]; then codex_path=$(command -v codex || true); fi
export PATH=/usr/bin:/bin
[ "$(uname -s)/$(uname -m)" = Darwin/arm64 ] || fail 'An Apple silicon Mac and a native arm64 session are required.'
[ "$(id -u)" != 0 ] || fail 'Run as your regular Mac user. Administrator privileges are unnecessary.'
case "$HOME" in /*) ;; *) fail 'Missing home directory.';; esac
target=''
case "${1:-}" in
  claude-code) target=claude-code; shift; set -- mcp "$@";;
  antigravity|agy) target=antigravity; shift; set -- mcp "$@";;
  claude-desktop) target=claude-desktop; shift; set -- mcp "$@";;
  cursor) target=cursor; shift; set -- mcp "$@";;
  gemini-cli|gemini) target=gemini-cli; shift; set -- mcp "$@";;
  kiro|kiro-cli) target=kiro; shift; set -- mcp "$@";;
  copilot-cli|copilot|github-copilot) target=copilot-cli; shift; set -- mcp "$@";;
  vscode|vs-code) target=vscode; shift; set -- mcp "$@";;
  qwen-code|qwen) target=qwen-code; shift; set -- mcp "$@";;
  kimi-cli|kimi|kimi-code) target=kimi-cli; shift; set -- mcp "$@";;
  qoder-cli) target=qoder-cli; shift; set -- mcp "$@";;
  codebuddy-cli) target=codebuddy-cli; shift; set -- mcp "$@";;
  opencode) target=opencode; shift; set -- mcp "$@";;
  zed) target=zed; shift; set -- mcp "$@";;
  lm-studio|lmstudio) target=lm-studio; shift; set -- mcp "$@";;
  cline-cli) target=cline-cli; shift; set -- mcp "$@";;
  droid|factory) target=droid; shift; set -- mcp "$@";;
  trae|trae-cn|trae-solo) target=trae; shift; set -- mcp "$@";;
  windsurf) target=windsurf; shift; set -- mcp "$@";;
  devin) target=devin; shift; set -- mcp "$@";;
  cline) target=cline; shift; set -- mcp "$@";;
  qoder|qoder-ide) target=qoder; shift; set -- mcp "$@";;
  codebuddy|codebuddy-ide) target=codebuddy; shift; set -- mcp "$@";;
  cherry-studio|cherry|cherrystudio) target=cherry-studio; shift; set -- mcp "$@";;
  chatbox) target=chatbox; shift; set -- mcp "$@";;
  jetbrains) target=jetbrains; shift; set -- mcp "$@";;
  vscode-local) target=vscode-local; shift; set -- mcp "$@";;
  openclaw) target=openclaw; shift; set -- mcp "$@";;
  chatgpt|chatgpt-web) fail 'This client requires a remote connection. No local stdio install. See https://paircanvas.com/app';;
  claude) fail 'Choose claude-desktop or claude-code for your current client.';;
  mcp)
    if [ "${2:-}" = --config ]; then
      case "${3:-}" in "$HOME"/*.json) target="$3";; *) fail 'Expected an absolute user MCP JSON config path under HOME.';; esac
      shift 3
      set -- mcp "$@"
    fi
    ;;
esac
[ "$#" = 1 ] || [ "$#" = 2 ] || fail 'Run /bin/sh install.sh --help for the supported assistant targets.'
if [ "$#" = 2 ]; then case "$2" in /*) ;; *) fail 'Expected an absolute ZIP path.';; esac; fi
host=$1
archive_host=$host
case "$host" in
  mcp)
    # The two release ZIPs share a runtime. No plugin manager is used here.
    archive_host=codex
    expected='c8c737cdce7d255949f3a4eac770f8678392c77f6dd76c7a2f618b7dd5322a18'
    cli=''
    if [ "$target" = claude-code ]; then
      for candidate in "$HOME/.local/bin/claude" "$HOME/.claude/local/claude" /opt/homebrew/bin/claude /usr/local/bin/claude; do
        if [ -x "$candidate" ] && [ -f "$candidate" ]; then cli="$candidate"; break; fi
      done
    fi
    ;;
  codex)
    expected='c8c737cdce7d255949f3a4eac770f8678392c77f6dd76c7a2f618b7dd5322a18'
    cli=/Applications/ChatGPT.app/Contents/Resources/codex-cli/bin/codex
    if [ ! -x "$cli" ]; then cli=/Applications/Codex.app/Contents/Resources/codex; fi
    if [ ! -x "$cli" ]; then cli="$codex_path"; fi
    case "$cli" in /*) [ -x "$cli" ] || fail 'Install Codex desktop first.';; *) fail 'Install Codex desktop or its official CLI first.';; esac
    ;;
  workbuddy)
    expected='4ae12fc18f30680142d3958bcaa069de82be81c9f7e48229d12886636e53b492'
    cli=/Applications/WorkBuddy.app/Contents/Resources/app.asar.unpacked/cli/dist/codebuddy-lite-wb.mjs
    [ -f "$cli" ] || fail 'WorkBuddy desktop was not found. Try installing from the Plugins panel.'
    ;;
  *) fail 'Unknown assistant. Use --list or mcp for manual stdio setup.';;
esac
version='0.9.6'
url='https://github.com/PairCanvas/PairCanvas/releases/download/v0.9.6/'"PairCanvas-$archive_host-$version-mac-arm64.zip"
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
# Only the verified archive supplies the runtime. Only an explicit MCP registration target can change client settings.
lockf -k -t 180 "$dir/install.lock" "$node" --input-type=module - "$host" "$cli" "$dir" "$version" "$target" <<'PAIR_CANVAS_JS'
// The manifest, both READMEs and the shell's accepted targets derive from this
// table. A target names one client profile. It never triggers app discovery.
export const clients = {
  codex: { name: "Codex", mode: "native" },
  workbuddy: { name: "WorkBuddy", mode: "native" },
  "claude-code": { name: "Claude Code", mode: "cli", schema: "stdio" },
  antigravity: {
    name: "Antigravity 2",
    mode: "register",
    path: ".gemini/config/mcp_config.json",
    aliases: ["agy"],
  },
  "claude-desktop": {
    name: "Claude Desktop",
    mode: "register",
    path: "Library/Application Support/Claude/claude_desktop_config.json",
  },
  cursor: { name: "Cursor", mode: "register", path: ".cursor/mcp.json" },
  "gemini-cli": {
    name: "Gemini CLI",
    mode: "register",
    path: ".gemini/settings.json",
    aliases: ["gemini"],
  },
  kiro: {
    name: "Kiro IDE / CLI",
    mode: "register",
    path: ".kiro/settings/mcp.json",
    aliases: ["kiro-cli"],
  },
  "copilot-cli": {
    name: "GitHub Copilot CLI",
    mode: "register",
    path: ".copilot/mcp-config.json",
    schema: "copilot",
    aliases: ["copilot", "github-copilot"],
  },
  vscode: {
    name: "VS Code · Copilot Global",
    mode: "register",
    path: ".copilot/mcp-config.json",
    schema: "copilot-stdio",
    aliases: ["vs-code"],
  },
  "qwen-code": {
    name: "Qwen Code",
    mode: "register",
    path: ".qwen/settings.json",
    aliases: ["qwen"],
  },
  "kimi-cli": {
    name: "Kimi Code CLI",
    mode: "register",
    path: ".kimi/mcp.json",
    aliases: ["kimi", "kimi-code"],
  },
  "qoder-cli": {
    name: "Qoder CLI",
    mode: "register",
    path: ".qoder/settings.json",
  },
  "codebuddy-cli": {
    name: "CodeBuddy CLI",
    mode: "register",
    path: ".codebuddy/.mcp.json",
  },
  opencode: {
    name: "OpenCode",
    mode: "register",
    path: ".config/opencode/opencode.json",
    schema: "opencode",
  },
  zed: {
    name: "Zed",
    mode: "register",
    path: ".config/zed/settings.json",
    schema: "zed",
  },
  "lm-studio": {
    name: "LM Studio",
    mode: "register",
    path: ".lmstudio/mcp.json",
    aliases: ["lmstudio"],
  },
  "cline-cli": {
    name: "Cline CLI",
    mode: "register",
    path: ".cline/data/settings/cline_mcp_settings.json",
  },
  droid: {
    name: "Factory Droid",
    mode: "register",
    path: ".factory/mcp.json",
    schema: "stdio",
    aliases: ["factory"],
  },
  trae: {
    name: "TRAE / TRAE CN",
    mode: "import",
    aliases: ["trae-cn", "trae-solo"],
    location: "MCP Servers > Add manually",
  },
  windsurf: {
    name: "Windsurf Cascade",
    mode: "import",
    location: "MCP settings > raw JSON",
  },
  devin: {
    name: "Devin Local",
    mode: "import",
    schema: "fields",
    location: "Customize > MCPs > This computer",
  },
  cline: {
    name: "Cline extension",
    mode: "import",
    location: "MCP Servers > Configure",
  },
  qoder: {
    name: "Qoder IDE",
    mode: "import",
    aliases: ["qoder-ide"],
    location: "MCP settings",
  },
  codebuddy: {
    name: "CodeBuddy IDE",
    mode: "import",
    aliases: ["codebuddy-ide"],
    location: "MCP settings",
  },
  "cherry-studio": {
    name: "Cherry Studio",
    mode: "import",
    schema: "fields",
    aliases: ["cherry", "cherrystudio"],
    location: "MCP > STDIO",
  },
  chatbox: {
    name: "Chatbox Desktop",
    mode: "import",
    schema: "fields",
    location: "MCP > Local (stdio)",
  },
  jetbrains: {
    name: "JetBrains AI Assistant",
    mode: "import",
    location: "AI Assistant > MCP",
  },
  "vscode-local": {
    name: "VS Code · Local",
    mode: "import",
    schema: "vscode",
    location: "MCP: Open User Configuration",
  },
  openclaw: {
    name: "OpenClaw",
    mode: "import",
    schema: "openclaw",
    location: "mcp.servers",
  },
  chatgpt: { name: "ChatGPT Web", mode: "remote", aliases: ["chatgpt-web"] },
};

export function clientSettings(schema, spec) {
  const { command, args } = spec;
  switch (schema) {
    case "copilot":
    case "copilot-stdio":
      return {
        mcpServers: {
          paircanvas: {
            type: schema === "copilot" ? "local" : "stdio",
            ...spec,
            tools: ["*"],
          },
        },
      };
    case "opencode":
      return {
        mcp: {
          paircanvas: {
            type: "local",
            command: [command, ...args],
            enabled: true,
          },
        },
      };
    case "zed":
      return { context_servers: { paircanvas: spec } };
    case "vscode":
      return { servers: { paircanvas: { type: "stdio", ...spec } } };
    case "stdio":
      return { mcpServers: { paircanvas: { type: "stdio", ...spec } } };
    case "fields":
      return { name: "paircanvas", command, args };
    case "openclaw":
      return { mcp: { servers: { paircanvas: spec } } };
    case undefined:
    case "standard":
      return { mcpServers: { paircanvas: spec } };
    default:
      throw Error("Unknown MCP schema");
  }
}

// Included verbatim in the verified installer. Only an explicit target can write.
// Preserve all prior bytes, including unknown settings and large numeric IDs.
import * as fs from "node:fs";
import { basename, dirname, resolve } from "node:path";
import { randomUUID } from "node:crypto";
import { isDeepStrictEqual } from "node:util";
import { isUtf8 } from "node:buffer";

function ensure(value) {
  if (!value) throw Error("Unsafe or ambiguous MCP configuration");
}
const object = (value) =>
  value !== null && typeof value === "object" && !Array.isArray(value);
const info = (path) => fs.lstatSync(path, { throwIfNoEntry: false });
function checkDir(path) {
  const st = info(path);
  ensure(
    st?.isDirectory() && st.uid === process.getuid() && !(st.mode & 0o022),
  );
}
const configLimit = 2 * 1024 * 1024;
function readConfig(file) {
  const st = info(file);
  if (!st) return null;
  ensure(
    st.isFile() &&
      st.nlink === 1 &&
      st.uid === process.getuid() &&
      !(st.mode & 0o022) &&
      (st.mode & 0o600) === 0o600 &&
      st.size <= configLimit,
  );
  const fd = fs.openSync(
    file,
    fs.constants.O_RDONLY | fs.constants.O_NOFOLLOW | fs.constants.O_NONBLOCK,
  );
  try {
    const opened = fs.fstatSync(fd);
    ensure(opened.ino === st.ino && opened.dev === st.dev);
    const bytes = fs.readFileSync(fd);
    ensure(isUtf8(bytes));
    return {
      ino: st.ino,
      dev: st.dev,
      time: st.ctimeMs,
      text: bytes.toString(),
    };
  } finally {
    fs.closeSync(fd);
  }
}

// JSON.parse validates syntax but accepts duplicate keys. Refuse ambiguous input
// before locating the opening brace of the top-level mcpServers object.
function insertion(text, section) {
  const stack = [];
  let at,
    servers = false;
  for (const match of text.matchAll(/"(?:[^"\\]|\\.)*"|[{}\[\]]/g)) {
    const token = match[0];
    if (token === "{" || token === "[") {
      if (servers || !stack.length) at = match.index + 1;
      servers = false;
      stack.push(new Set());
    } else if (token === "}" || token === "]") stack.pop();
    else if (/^\s*:/.test(text.slice(match.index + token.length))) {
      const key = JSON.parse(token);
      const keys = stack.at(-1);
      ensure(!keys.has(key));
      keys.add(key);
      servers = stack.length === 1 && key === section;
    }
  }
  return at;
}

export function mergeServer(original, spec, section = "mcpServers") {
  const text = original.trim() ? original : "{}\n";
  const config = JSON.parse(text);
  ensure(object(config));
  const at = insertion(text, section);
  const nested = Object.hasOwn(config, section);
  const servers = nested ? config[section] : {};
  ensure(object(servers));
  for (const [name, value] of Object.entries(servers)) {
    if (
      name
        .toLowerCase()
        .replace(/[\s_-]/g, "")
        .startsWith("paircanvas") ||
      (isDeepStrictEqual(value?.command, spec.command) &&
        isDeepStrictEqual(value.args, spec.args))
    ) {
      ensure(name === "paircanvas" && isDeepStrictEqual(value, spec));
    }
  }
  if (Object.hasOwn(servers, "paircanvas")) return original;
  const entry = { paircanvas: spec };
  const add = nested ? entry : { [section]: entry };
  const comma = Object.keys(nested ? servers : config).length ? "," : "";
  const result =
    text.slice(0, at) +
    JSON.stringify(add, null, 2).slice(1, -1) +
    comma +
    text.slice(at);
  const expected = { ...config, [section]: { ...servers, ...entry } };
  ensure(isDeepStrictEqual(JSON.parse(result), expected));
  return result;
}

export function registerStdio(
  home,
  target,
  spec,
  profile,
  section = "mcpServers",
) {
  const ag = target === "antigravity";
  checkDir(home);
  const fixed = profile?.path || (ag ? ".gemini/config/mcp_config.json" : null);
  const file = fixed ? resolve(home, fixed) : target;
  ensure(
    file.startsWith(home + "/") &&
      file === resolve(file) &&
      !/[\x00-\x1f]/.test(file),
  );
  ensure(
    fixed ||
      /^(?:[\w.-]*mcp[\w.-]*|claude_desktop_config)\.json$/i.test(
        basename(file),
      ),
  );
  const dir = dirname(file);
  const checkParents = (create) => {
    let path = home;
    for (const part of dir
      .slice(home.length + 1)
      .split("/")
      .filter(Boolean)) {
      path = resolve(path, part);
      if (create && !info(path)) fs.mkdirSync(path, { mode: 0o700 });
      checkDir(path);
    }
  };
  if (ag) {
    const parent = resolve(home, ".gemini");
    const legacy = resolve(parent, "antigravity");
    if (info(parent)) {
      checkDir(parent);
      if (info(legacy)) {
        checkDir(legacy);
        if (info(resolve(legacy, "mcp_config.json")) && !info(file))
          throw Error("Check the active Antigravity profile");
      }
    }
  }
  // Only named profiles may create directories. Never follow profile
  // overrides or silently create a second config alongside an older one.
  if (fixed) {
    if (target === "cline-cli") ensure(!process.env.CLINE_MCP_SETTINGS_PATH);
    if (target === "gemini-cli") ensure(!process.env.GEMINI_CLI_HOME);
    if (target === "opencode")
      ensure(
        !process.env.OPENCODE_CONFIG &&
          !process.env.OPENCODE_CONFIG_DIR &&
          !process.env.OPENCODE_CONFIG_CONTENT &&
          !info(file + "c"),
      );
    if (["zed", "opencode"].includes(target))
      ensure(
        !process.env.XDG_CONFIG_HOME ||
          process.env.XDG_CONFIG_HOME === resolve(home, ".config"),
      );
    if (["vscode", "copilot-cli"].includes(target))
      ensure(
        !process.env.COPILOT_HOME || process.env.COPILOT_HOME === dirname(file),
      );
    if (target === "codebuddy-cli")
      ensure(
        !info(resolve(home, ".codebuddy/mcp.json")) &&
          (!info(resolve(home, ".codebuddy.json")) || info(file)),
      );
  }
  checkParents(Boolean(fixed));
  const before = readConfig(file);
  if (!fixed && before?.text.trim()) {
    const current = JSON.parse(before.text);
    ensure(
      object(current) &&
        (!Object.keys(current).length || Object.hasOwn(current, "mcpServers")),
    );
  }
  const text = mergeServer(before?.text ?? "", spec, section);
  if (before?.text === text) return "Already registered";
  ensure(Buffer.byteLength(text, "utf8") <= configLimit);
  const tmp = resolve(dir, ".paircanvas-" + randomUUID() + ".tmp");
  const fd = fs.openSync(tmp, "wx", 0o600);
  try {
    try {
      fs.writeFileSync(fd, text);
      fs.fsyncSync(fd);
    } finally {
      fs.closeSync(fd);
    }
    checkParents(false);
    ensure(isDeepStrictEqual(readConfig(file), before));
    if (before) fs.renameSync(tmp, file);
    else fs.linkSync(tmp, file);
  } finally {
    if (info(tmp)) fs.unlinkSync(tmp);
  }
  ensure(readConfig(file)?.text === text);
  return "Registered";
}

// Bundled into install.sh. Only modify the requested registration. Never log config contents.
import { createHash } from "node:crypto";
import { spawnSync } from "node:child_process";
import { existsSync, lstatSync, renameSync } from "node:fs";
import { homedir } from "node:os";
import { join } from "node:path";

const [host, cli, dir, version, targetConfig] = process.argv.slice(2);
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
  const key =
    host === "mcp" && targetConfig
      ? Object.hasOwn(clients, targetConfig)
        ? targetConfig
        : "config-" +
          createHash("sha256").update(targetConfig).digest("hex").slice(0, 16)
      : null;
  const spec = {
    command: join(target, "runtime/node/bin/node"),
    args: [
      join(target, "runtime/server/main.mjs"),
      host,
      ...(key ? ["--profile=" + key] : []),
    ],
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
        tools?.some((tool) => tool.name === "open_paircanvas") &&
        tools.some((tool) => tool.name === "list_works")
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
  const profile = Object.hasOwn(clients, targetConfig)
    ? clients[targetConfig]
    : null;
  const config = clientSettings(profile?.schema, spec);
  const next =
    " Reload MCP servers and check for open_paircanvas in the assistant. Client activation is not yet verified.";
  if (profile?.mode === "import" || (profile?.mode === "cli" && !cli)) {
    const how =
      profile.location ||
      "Claude Code CLI (claude mcp add --transport stdio --scope user paircanvas -- <command> <args...>)";
    console.error(
      "Manual step required for " +
        profile.name +
        ". No client settings were changed. Add just paircanvas in " +
        how +
        "." +
        next,
    );
    console.log(JSON.stringify(config, null, 2));
  } else if (profile?.mode === "cli" && targetConfig === "claude-code") {
    // Only the official CLI owns the Claude Code user profile. Never pass
    // --force or expose the contents of its config, stderr or stdout.
    const added = spawnSync(
      cli,
      [
        "mcp",
        "add",
        "--transport",
        "stdio",
        "--scope",
        "user",
        "paircanvas",
        "--",
        spec.command,
        ...spec.args,
      ],
      {
        cwd: dir,
        encoding: "utf8",
        timeout: 30000,
        env: {
          ...process.env,
          CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC: "1",
          DISABLE_AUTOUPDATER: "1",
        },
      },
    );
    if (added.status !== 0)
      stop(
        "Claude Code could not confirm registration. Check for an existing paircanvas entry with /mcp. Do not replace or enable it automatically.",
      );
    console.log(
      "Registered paircanvas " + version + " through Claude Code CLI." + next,
    );
  } else if (targetConfig) {
    try {
      const section = Object.keys(config)[0];
      const result = registerStdio(
        homedir(),
        targetConfig,
        config[section].paircanvas,
        profile,
        section,
      );
      console.log(
        result +
          " paircanvas " +
          version +
          " in " +
          (profile?.name || "the selected MCP config") +
          "." +
          next,
      );
    } catch {
      stop(
        "Could not safely confirm MCP registration. Check the active profile, permissions, JSON syntax or a conflicting/disabled entry. Do not overwrite settings. Use mcp without --config for manual setup.",
      );
    }
  } else {
    console.error(
      "Local server ready. Add this stdio server to the current assistant and verify open_paircanvas there. No client settings were changed.",
    );
    console.log(JSON.stringify({ mcpServers: { paircanvas: spec } }, null, 2));
  }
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
