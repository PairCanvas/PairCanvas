#!/bin/sh
# PairCanvas v0.10.0-alpha.1 installer • Pure macOS system tools, zero Node dependency.
# Run only for the assistant the user asked to install into.
set -eu
umask 077

VERSION='0.10.0-alpha.1'
TAG='v0.10.0-alpha.1'
ZIP_NAME='PairCanvas-v0.10.0-alpha.1-mac-arm64.zip'
ZIP_URL="https://github.com/PairCanvas/PairCanvas/releases/download/$TAG/$ZIP_NAME"
ZIP_SHA256='793236c1844f68221e995957842201623ca42344bd284638a8b06ceb26d5dd3e'
TEAM_OU='H7BC6J5SQ4'

fail() { printf '%s\n' "$1" >&2; exit 1; }
unset CDPATH NODE_OPTIONS NODE_PATH PYTHONPATH PYTHONHOME

usage() {
  /bin/cat <<'PAIR_CANVAS_USAGE'
Usage:
  /bin/sh install.sh TARGET [absolute ZIP path]
  /bin/sh install.sh mcp --config "/absolute/path/to/mcp.json" [absolute ZIP path]
  /bin/sh install.sh doctor
  /bin/sh install.sh uninstall

Select the current assistant only. Import targets print settings and require a client step.
orca                register    Orca (Codex + Antigravity + Claude Code)
codex               native      Codex
workbuddy           register    WorkBuddy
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

Orca registers shared PairCanvas MCP for Codex (with Orca env_vars), Antigravity 2, and Claude Code (when installed).
Antigravity 2 uses its shared user MCP config (~/.gemini/config/mcp_config.json).
The mcp target installs the shared native engine and prints stdio JSON without writing client settings.
For another compatible mcpServers client: /bin/sh install.sh mcp --config "/absolute/path/to/mcp.json" [absolute ZIP path]
PAIR_CANVAS_USAGE
}

if [ "$#" = 0 ] || { [ "$#" = 1 ] && { [ "$1" = --help ] || [ "$1" = -h ] || [ "$1" = --list ]; }; }; then
  usage
  exit 0
fi

ORIG_PATH="${PATH:-/usr/bin:/bin:/usr/sbin:/sbin}"
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
[ "$(uname -s)/$(uname -m)" = Darwin/arm64 ] || fail 'An Apple silicon Mac and a native arm64 session are required.'
[ "$(id -u)" != 0 ] || fail 'Run as your regular Mac user. Administrator privileges are unnecessary.'
case "${HOME:-}" in /*) ;; *) fail 'Missing home directory.';; esac

VNEXT_ROOT="$HOME/Library/Application Support/PairCanvas/vnext"
LAUNCHER_BIN="$VNEXT_ROOT/Launcher/paircanvas-launcher"

compute_app_data() {
  # macOS Unix domain sockets have a 104-byte path limit (sun_path).
  sock="$VNEXT_ROOT/Runtime/studio.sock"
  if [ "${#sock}" -lt 104 ]; then
    printf '%s\n' "$VNEXT_ROOT"
  else
    alt="$HOME/.pc"
    altsock="$alt/Runtime/studio.sock"
    [ "${#altsock}" -lt 104 ] || fail 'HOME path is too long for private macOS studio socket.'
    printf '%s\n' "$alt"
  fi
}

verify_codesign_bin() {
  bin_path="$1"
  bin_name="$2"
  req="anchor apple generic and identifier \"com.paircanvas.$bin_name\" and certificate leaf[subject.OU] = \"$TEAM_OU\" and certificate 1[field.1.2.840.113635.100.6.2.6] exists and certificate leaf[field.1.2.840.113635.100.6.1.13] exists"
  /usr/bin/codesign --verify --strict -R="$req" "$bin_path" 2>/dev/null || fail "Code signature verification failed for $bin_name."
}

if [ "$1" = doctor ]; then
  [ "$#" = 1 ] || fail 'Usage: /bin/sh install.sh doctor'
  [ -x "$LAUNCHER_BIN" ] || fail 'PairCanvas v0.10.0 is not installed yet.'
  verify_codesign_bin "$LAUNCHER_BIN" paircanvas-launcher
  daemon_link="$VNEXT_ROOT/Launcher/paircanvasd"
  [ -L "$daemon_link" ] || fail 'Installed daemon pointer missing.'
  daemon_real=$(/usr/bin/python3 -c 'import os,sys; print(os.path.realpath(sys.argv[1]))' "$daemon_link")
  [ -x "$daemon_real" ] || fail 'Installed daemon binary missing.'
  verify_codesign_bin "$daemon_real" paircanvasd
  cloudlink_real="$(dirname "$daemon_real")/pc-cloudlink"
  [ -x "$cloudlink_real" ] || fail 'Installed cloudlink binary missing.'
  verify_codesign_bin "$cloudlink_real" pc-cloudlink
  APP_DATA="$(compute_app_data)"
  /usr/bin/python3 - "$VNEXT_ROOT" "$APP_DATA" "$VERSION" "$daemon_real" <<'PAIR_CANVAS_DOCTOR'
import json, os, signal, socket, subprocess, sys, time

vnext, app_data, version, daemon_real = sys.argv[1:5]
home = os.path.realpath(os.environ["HOME"])
launcher = os.path.join(vnext, "Launcher", "paircanvas-launcher")
env = {
    "HOME": home,
    "CFFIXED_USER_HOME": home,
    "PATH": "/usr/bin:/bin:/usr/sbin:/sbin",
    "PAIRCANVAS_TELEMETRY_DISABLED": "1",
    "DO_NOT_TRACK": "1",
}

for exe, svc in [(launcher, "paircanvas-launcher"), (daemon_real, "paircanvasd")]:
    p = subprocess.run([exe, "--health"], capture_output=True, text=True, timeout=10, env=env)
    if p.returncode != 0:
        sys.stderr.write(f"Health check failed for {svc}\n")
        sys.exit(1)
    h = json.loads(p.stdout)
    if h.get("status") != "ok" or h.get("service") != svc or h.get("version") != version:
        sys.stderr.write(f"Unexpected health payload from {svc}\n")
        sys.exit(1)

sock_path = os.path.join(app_data, "Runtime", "studio.sock")
def socket_alive():
    if not os.path.exists(sock_path):
        return False
    s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
    try:
        s.settimeout(1.0)
        s.connect(sock_path)
        return True
    except OSError:
        return False
    finally:
        s.close()

started_daemon = None
if not socket_alive():
    os.makedirs(os.path.join(app_data, "Runtime"), mode=0o700, exist_ok=True)
    os.makedirs(os.path.join(app_data, "run"), mode=0o700, exist_ok=True)
    web_root = os.path.join(os.path.dirname(daemon_real), "dist")
    started_daemon = subprocess.Popen(
        [launcher, "serve", "--app-data", app_data, "--port", "0", "--web-root", web_root],
        stdin=subprocess.DEVNULL,
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
        env=env,
    )
    deadline = time.time() + 12.0
    while time.time() < deadline:
        if started_daemon.poll() is not None:
            sys.stderr.write("Engine failed to start during doctor probe.\n")
            sys.exit(1)
        if socket_alive():
            break
        time.sleep(0.05)
    else:
        started_daemon.terminate()
        started_daemon.wait(timeout=3)
        sys.stderr.write("Engine socket did not become ready during doctor probe.\n")
        sys.exit(1)

try:
    bridge = subprocess.Popen(
        [launcher, "mcp", "--app-data", app_data, "--profile", "doctor"],
        stdin=subprocess.PIPE,
        stdout=subprocess.PIPE,
        stderr=subprocess.DEVNULL,
        text=True,
        env=env,
    )
    try:
        def rpc(req):
            bridge.stdin.write(json.dumps(req) + "\n")
            bridge.stdin.flush()
            if "id" not in req:
                return None
            rid = req["id"]
            deadline = time.time() + 12.0
            while time.time() < deadline:
                line = bridge.stdout.readline()
                if not line:
                    break
                line = line.strip()
                if not line:
                    continue
                msg = json.loads(line)
                if msg.get("id") == rid:
                    return msg
            return None

        r1 = rpc({"jsonrpc": "2.0", "id": 1, "method": "initialize", "params": {"protocolVersion": "2025-11-25", "capabilities": {}, "clientInfo": {"name": "paircanvas-doctor", "version": version}}})
        rpc({"jsonrpc": "2.0", "method": "notifications/initialized", "params": {}})
        r2 = rpc({"jsonrpc": "2.0", "id": 2, "method": "tools/list", "params": {}})
        r3 = rpc({"jsonrpc": "2.0", "id": 3, "method": "tools/call", "params": {"name": "list_canvases", "arguments": {}}})
        bridge.stdin.close()
        res = {k: v for k, v in [(1, r1), (2, r2), (3, r3)] if v is not None}
        try:
            bridge.wait(timeout=3)
        except subprocess.TimeoutExpired:
            bridge.terminate()
            bridge.wait(timeout=2)
    finally:
        if bridge.poll() is None:
            bridge.kill()
            bridge.wait()

    if 2 not in res or "result" not in res[2] or 3 not in res or "result" not in res[3]:
        sys.stderr.write("MCP probe failed.\n")
        sys.exit(1)
    tools = [t["name"] for t in res[2]["result"].get("tools", [])]
    lc = res[3]["result"]
    if len(tools) != 16 or "open_paircanvas" not in tools or lc.get("isError") is True:
        sys.stderr.write(f"Unexpected MCP probe result: tools={len(tools)}, isError={lc.get('isError')}\n")
        sys.exit(1)
finally:
    if started_daemon is not None and started_daemon.poll() is None:
        started_daemon.terminate()
        try:
            started_daemon.wait(timeout=5)
        except subprocess.TimeoutExpired:
            started_daemon.kill()
            started_daemon.wait()

print(json.dumps({
    "status": "ok",
    "version": version,
    "launcher": launcher,
    "daemon": daemon_real,
    "appDataDir": app_data,
    "tools": len(tools),
    "listCanvases": True,
}))
PAIR_CANVAS_DOCTOR
  exit 0
fi

if [ "$1" = uninstall ]; then
  [ "$#" = 1 ] || fail 'Usage: /bin/sh install.sh uninstall'
  if [ ! -e "$VNEXT_ROOT/Launcher" ] && [ ! -e "$VNEXT_ROOT/Installers/managed-engine.json" ] && [ ! -e "$VNEXT_ROOT/Installers/current-codex.json" ]; then
    fail 'No PairCanvas v0.10.0 engine installation found.'
  fi
  APP_DATA="$(compute_app_data)"
  /usr/bin/python3 - "$VNEXT_ROOT" "$APP_DATA" "$ORIG_PATH" <<'PAIR_CANVAS_UNINSTALL'
import fcntl, json, os, shutil, stat, subprocess, sys, uuid

vnext, app_data, orig_path = sys.argv[1], sys.argv[2], sys.argv[3]
home = os.path.realpath(os.environ["HOME"])
runtime_dir = os.path.join(app_data, "Runtime")
locks = []
if os.path.isdir(runtime_dir):
    for name in ("orca-vnext.lock", "studio.lock"):
        p = os.path.join(runtime_dir, name)
        if os.path.exists(p):
            fd = os.open(p, os.O_RDWR | os.O_NOFOLLOW)
            try:
                fcntl.flock(fd, fcntl.LOCK_EX | fcntl.LOCK_NB)
            except BlockingIOError:
                os.close(fd)
                sys.stderr.write("Cannot lock engine for uninstall. Close active assistants and PairCanvas previews first.\n")
                sys.exit(1)
            locks.append(fd)

marker_path = os.path.join(vnext, "Installers", "managed-engine.json")
marker = {}
if os.path.isfile(marker_path):
    try:
        marker = json.load(open(marker_path, "r", encoding="utf-8"))
    except Exception:
        marker = {}

def is_managed_entry(entry):
    if not isinstance(entry, dict):
        return False
    cmd = entry.get("command")
    prefixes = tuple(
        os.path.join(base, "Library", "Application Support", "PairCanvas") + os.sep
        for base in {home, os.path.normpath(os.environ["HOME"])}
    )
    if isinstance(cmd, str) and cmd.startswith(prefixes):
        return True
    if isinstance(cmd, list) and cmd and isinstance(cmd[0], str) and cmd[0].startswith(prefixes):
        return True
    return False

codex_removed = False
codex_cfg = marker.get("codexConfigPath")
codex_block = marker.get("codexBlock")
if codex_cfg and codex_block and os.path.isfile(codex_cfg):
    st = os.lstat(codex_cfg)
    if stat.S_ISREG(st.st_mode) and st.st_nlink == 1 and st.st_uid == os.getuid() and not (st.st_mode & 0o022):
        text = open(codex_cfg, "r", encoding="utf-8").read()
        if codex_block in text:
            updated = text.replace(codex_block, "", 1)
            if not updated.strip() and marker.get("codexCreated"):
                os.unlink(codex_cfg)
                codex_removed = True
            else:
                tmp = os.path.join(os.path.dirname(codex_cfg), f".paircanvas-uninstall-{uuid.uuid4().hex}.tmp")
                fd = os.open(tmp, os.O_WRONLY | os.O_CREAT | os.O_EXCL, 0o600)
                try:
                    os.write(fd, updated.encode("utf-8"))
                    os.fsync(fd)
                finally:
                    os.close(fd)
                os.replace(tmp, codex_cfg)
                codex_removed = True

stdio_cleaned = []
stdio_regs = marker.get("stdioRegistrations")
if isinstance(stdio_regs, list):
    for reg in stdio_regs:
        if not isinstance(reg, dict):
            continue
        cfg_path = reg.get("path")
        section = reg.get("section")
        server = reg.get("server")
        if not (cfg_path and section and server):
            continue
        cfg_path = os.path.normpath(cfg_path)
        if not cfg_path.startswith(home + os.sep) or not os.path.isfile(cfg_path):
            continue
        st = os.lstat(cfg_path)
        if not stat.S_ISREG(st.st_mode) or st.st_nlink != 1 or st.st_uid != os.getuid() or (st.st_mode & 0o022):
            continue
        try:
            data = json.load(open(cfg_path, "r", encoding="utf-8"))
        except Exception:
            continue
        if not isinstance(data, dict) or not isinstance(data.get(section), dict):
            continue
        existing = data[section].get(server)
        if not is_managed_entry(existing):
            continue
        del data[section][server]
        if not data[section]:
            del data[section]
        if not data and reg.get("created"):
            os.unlink(cfg_path)
            stdio_cleaned.append(cfg_path)
        else:
            rendered = json.dumps(data, indent=2, ensure_ascii=False) + "\n"
            tmp = os.path.join(os.path.dirname(cfg_path), f".paircanvas-uninstall-{uuid.uuid4().hex}.tmp")
            fd = os.open(tmp, os.O_WRONLY | os.O_CREAT | os.O_EXCL, 0o600)
            try:
                os.write(fd, rendered.encode("utf-8"))
                os.fsync(fd)
            finally:
                os.close(fd)
            os.replace(tmp, cfg_path)
            stdio_cleaned.append(cfg_path)

claude_cleaned = False
if marker.get("claudeCodeRegistered"):
    claude_candidates = []
    if marker.get("claudeCli"):
        claude_candidates.append(marker["claudeCli"])
    for p in orig_path.split(":"):
        if p:
            claude_candidates.append(os.path.join(p, "claude"))
    claude_candidates.extend([
        os.path.join(home, ".local", "bin", "claude"),
        os.path.join(home, ".claude", "local", "claude"),
        "/opt/homebrew/bin/claude",
        "/usr/local/bin/claude",
    ])
    claude_bin = None
    for cand in claude_candidates:
        if cand and os.path.isfile(cand) and os.access(cand, os.X_OK):
            claude_bin = cand
            break
    if claude_bin:
        env = dict(os.environ)
        env["CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC"] = "1"
        env["DISABLE_AUTOUPDATER"] = "1"
        try:
            proc = subprocess.run(
                [claude_bin, "mcp", "remove", "--scope", "user", "paircanvas"],
                cwd=home,
                capture_output=True,
                text=True,
                timeout=15,
                env=env,
            )
            claude_cleaned = proc.returncode == 0
        except Exception:
            claude_cleaned = False

launcher_dir = os.path.join(vnext, "Launcher")
engine_dir = None
daemon_link = os.path.join(launcher_dir, "paircanvasd")
if os.path.islink(daemon_link):
    target = os.path.realpath(daemon_link)
    cand = os.path.dirname(target)
    if os.path.dirname(cand) == os.path.join(vnext, "Engines"):
        engine_dir = cand

if os.path.isdir(launcher_dir) and not os.path.islink(launcher_dir):
    shutil.rmtree(launcher_dir)
if engine_dir and os.path.isdir(engine_dir) and not os.path.islink(engine_dir):
    shutil.rmtree(engine_dir)
if os.path.isfile(marker_path):
    os.unlink(marker_path)

for fd in locks:
    os.close(fd)

print(json.dumps({
    "status": "uninstalled",
    "dataRetained": True,
    "codexConfigCleaned": codex_removed,
    "stdioConfigsCleaned": stdio_cleaned,
    "claudeCodeCleaned": claude_cleaned,
}))
PAIR_CANVAS_UNINSTALL
  exit 0
fi

target=''
custom_config=''
case "$1" in
  orca) target=orca; shift;;
  codex) target=codex; shift;;
  workbuddy) target=workbuddy; shift;;
  claude-code) target=claude-code; shift;;
  antigravity|agy) target=antigravity; shift;;
  claude-desktop) target=claude-desktop; shift;;
  cursor) target=cursor; shift;;
  gemini-cli|gemini) target=gemini-cli; shift;;
  kiro|kiro-cli) target=kiro; shift;;
  copilot-cli|copilot|github-copilot) target=copilot-cli; shift;;
  vscode|vs-code) target=vscode; shift;;
  qwen-code|qwen) target=qwen-code; shift;;
  kimi-cli|kimi|kimi-code) target=kimi-cli; shift;;
  qoder-cli) target=qoder-cli; shift;;
  codebuddy-cli) target=codebuddy-cli; shift;;
  opencode) target=opencode; shift;;
  zed) target=zed; shift;;
  lm-studio|lmstudio) target=lm-studio; shift;;
  cline-cli) target=cline-cli; shift;;
  droid|factory) target=droid; shift;;
  trae|trae-cn|trae-solo) target=trae; shift;;
  windsurf) target=windsurf; shift;;
  devin) target=devin; shift;;
  cline) target=cline; shift;;
  qoder|qoder-ide) target=qoder; shift;;
  codebuddy|codebuddy-ide) target=codebuddy; shift;;
  cherry-studio|cherry|cherrystudio) target=cherry-studio; shift;;
  chatbox) target=chatbox; shift;;
  jetbrains) target=jetbrains; shift;;
  vscode-local) target=vscode-local; shift;;
  openclaw) target=openclaw; shift;;
  chatgpt|chatgpt-web) fail 'This client requires a remote connection. No local stdio install. See https://paircanvas.com/app';;
  claude) fail 'Choose claude-desktop or claude-code for your current client.';;
  mcp)
    target=mcp
    shift
    if [ "${1:-}" = --config ]; then
      [ "$#" -ge 2 ] || fail 'Expected an absolute user MCP JSON config path after --config.'
      case "$2" in "$HOME"/*.json) custom_config="$2";; *) fail 'Expected an absolute user MCP JSON config path under HOME.';; esac
      shift 2
    fi
    ;;
  *) fail 'Unknown assistant. Run /bin/sh install.sh --list for supported targets.';;
esac

[ "$#" = 0 ] || [ "$#" = 1 ] || fail 'Run /bin/sh install.sh --help for usage.'
local_zip=''
if [ "$#" = 1 ]; then
  case "$1" in /*) local_zip="$1";; *) fail 'Expected an absolute ZIP path.';; esac
  [ -f "$local_zip" ] || fail 'ZIP file not found.'
fi

base="$HOME/Library/Application Support/PairCanvas"
cache_dir="$base/Installers/v$VERSION"
for part in "$HOME/Library" "$HOME/Library/Application Support" "$base" "$base/Installers" "$cache_dir"; do
  [ ! -L "$part" ] || fail "Installation stopped because a path is a symbolic link: $part"
  mkdir -p "$part"
  [ "$(stat -f '%u' "$part")" = "$(id -u)" ] || fail "Check the owner of the installation folder: $part"
done

tmp=$(mktemp -d "$cache_dir/.stage.XXXXXXXX")
partial="$cache_dir/release.partial"
downloading=no
cleanup() {
  if [ "$downloading" = yes ] && [ -s "$tmp/download.zip" ] && [ ! -e "$partial" ] && [ ! -L "$partial" ]; then
    mv -n "$tmp/download.zip" "$partial" || true
  fi
  rm -rf "$tmp"
}
trap cleanup EXIT
trap 'exit 1' INT HUP TERM

zip_cache="$cache_dir/$ZIP_NAME"
[ ! -L "$zip_cache" ] || fail 'Unexpected cache path.'

if [ -n "$local_zip" ]; then
  cp "$local_zip" "$tmp/download.zip"
  input="$tmp/download.zip"
elif [ -f "$zip_cache" ] && [ "$(shasum -a 256 < "$zip_cache" | cut -d' ' -f1)" = "$ZIP_SHA256" ]; then
  input="$zip_cache"
else
  echo "Downloading PairCanvas $VERSION from GitHub (about 7.2 MiB)..." >&2
  [ ! -L "$partial" ] || fail 'Unexpected partial download path.'
  if [ -f "$partial" ]; then
    [ "$(stat -f '%l' "$partial")" = 1 ] || fail 'Stopped. The partial download has multiple hard links.'
    mv "$partial" "$tmp/download.zip"
  fi
  downloading=yes
  attempt=1
  while :; do
    if [ -s "$tmp/download.zip" ]; then
      echo "Received $(stat -f '%z' "$tmp/download.zip") bytes. Resuming from GitHub..." >&2
    fi
    status=0
    http=$(curl -q -fsSL --proto '=https' --proto-redir '=https' --continue-at - \
      --speed-limit 49152 --speed-time 20 --max-time 300 --connect-timeout 15 \
      --max-filesize 104857600 --write-out '%{http_code}' -o "$tmp/download.zip" "$ZIP_URL") || status=$?
    if [ "$http" = 416 ]; then
      if [ -f "$tmp/download.zip" ] && [ "$(shasum -a 256 < "$tmp/download.zip" | cut -d' ' -f1)" = "$ZIP_SHA256" ]; then break; fi
      echo 'Invalid partial download. Starting over...' >&2
      status=33
    fi
    case "$status" in
      0) break ;;
      33|36) : > "$tmp/download.zip" ;;
      5|6|7|16|18|22|28|35|52|55|56|92) ;;
      *) downloading=no; fail 'Download failed. Check the network and free disk space.' ;;
    esac
    [ "$attempt" -lt 4 ] || fail "Interrupted. Retry to resume or pass the downloaded ZIP as an argument. $ZIP_URL"
    echo 'Slow or interrupted connection. Retrying...' >&2
    sleep "$attempt"
    attempt=$((attempt + 1))
  done
  downloading=no
  input="$tmp/download.zip"
fi

[ "$(shasum -a 256 < "$input" | cut -d' ' -f1)" = "$ZIP_SHA256" ] || fail "SHA-256 mismatch. Stopped. Download the matching ZIP again. $ZIP_URL"
if [ "$input" = "$tmp/download.zip" ] && [ ! -f "$zip_cache" ]; then
  cp "$input" "$tmp/cache.tmp" && mv -f "$tmp/cache.tmp" "$zip_cache"
fi

echo 'Package SHA-256 verified. Checking Apple Developer ID signatures...' >&2
/usr/bin/ditto -x -k "$input" "$tmp/extracted"
ENGINE_SRC="$tmp/extracted/PairCanvas-$TAG/Engine"
[ -d "$ENGINE_SRC" ] && [ -f "$ENGINE_SRC/manifest.json" ] || fail 'Invalid release archive layout: Engine missing.'

verify_codesign_bin "$ENGINE_SRC/bin/paircanvas-launcher" paircanvas-launcher
verify_codesign_bin "$ENGINE_SRC/bin/paircanvasd" paircanvasd
verify_codesign_bin "$ENGINE_SRC/bin/pc-cloudlink" pc-cloudlink
echo 'Developer ID signatures verified.' >&2

APP_DATA="$(compute_app_data)"

claude_cli=''
if [ "$target" = claude-code ] || [ "$target" = orca ]; then
  found_claude="$(PATH="$ORIG_PATH" command -v claude 2>/dev/null || true)"
  for candidate in "$found_claude" "$HOME/.local/bin/claude" "$HOME/.claude/local/claude" /opt/homebrew/bin/claude /usr/local/bin/claude; do
    if [ -n "$candidate" ] && [ -x "$candidate" ] && [ -f "$candidate" ]; then claude_cli="$candidate"; break; fi
  done
fi

codex_cli=''
if [ "$target" = codex ] || [ "$target" = orca ]; then
  found_codex="$(PATH="$ORIG_PATH" command -v codex 2>/dev/null || true)"
  for candidate in \
    "$found_codex" \
    /Applications/ChatGPT.app/Contents/Resources/codex-cli/bin/codex \
    /Applications/Codex.app/Contents/Resources/codex \
    "$HOME/.local/bin/codex" \
    /opt/homebrew/bin/codex \
    /usr/local/bin/codex; do
    if [ -n "$candidate" ] && [ -x "$candidate" ] && [ -f "$candidate" ]; then codex_cli="$candidate"; break; fi
  done
fi

[ ! -L "$cache_dir/install.lock" ] || fail 'Unexpected lock path.'
/usr/bin/lockf -k -t 180 "$cache_dir/install.lock" /usr/bin/python3 - \
  "$ENGINE_SRC" "$VNEXT_ROOT" "$APP_DATA" "$VERSION" "$target" "$custom_config" "$claude_cli" "$codex_cli" <<'PAIR_CANVAS_PY'
import hashlib
import json
import os
import re
import shutil
import socket
import stat
import subprocess
import sys
import tempfile
import time
import uuid

engine_src, vnext_root, app_data, version, target, custom_config, claude_cli, codex_cli = sys.argv[1:9]
home = os.path.realpath(os.environ["HOME"])

CLIENTS = {
    "orca": {"name": "Orca (Codex + Antigravity + Claude Code)", "mode": "orca"},
    "codex": {"name": "Codex", "mode": "codex"},
    "workbuddy": {"name": "WorkBuddy", "mode": "register", "path": ".workbuddy/mcp.json"},
    "claude-code": {"name": "Claude Code", "mode": "cli", "schema": "stdio"},
    "antigravity": {"name": "Antigravity 2", "mode": "register", "path": ".gemini/config/mcp_config.json", "aliases": ["agy"]},
    "claude-desktop": {"name": "Claude Desktop", "mode": "register", "path": "Library/Application Support/Claude/claude_desktop_config.json"},
    "cursor": {"name": "Cursor", "mode": "register", "path": ".cursor/mcp.json"},
    "gemini-cli": {"name": "Gemini CLI", "mode": "register", "path": ".gemini/settings.json", "aliases": ["gemini"]},
    "kiro": {"name": "Kiro IDE / CLI", "mode": "register", "path": ".kiro/settings/mcp.json", "aliases": ["kiro-cli"]},
    "copilot-cli": {"name": "GitHub Copilot CLI", "mode": "register", "path": ".copilot/mcp-config.json", "schema": "copilot", "aliases": ["copilot", "github-copilot"]},
    "vscode": {"name": "VS Code · Copilot Global", "mode": "register", "path": ".copilot/mcp-config.json", "schema": "copilot-stdio", "aliases": ["vs-code"]},
    "qwen-code": {"name": "Qwen Code", "mode": "register", "path": ".qwen/settings.json", "aliases": ["qwen"]},
    "kimi-cli": {"name": "Kimi Code CLI", "mode": "register", "path": ".kimi/mcp.json", "aliases": ["kimi", "kimi-code"]},
    "qoder-cli": {"name": "Qoder CLI", "mode": "register", "path": ".qoder/settings.json"},
    "codebuddy-cli": {"name": "CodeBuddy CLI", "mode": "register", "path": ".codebuddy/.mcp.json"},
    "opencode": {"name": "OpenCode", "mode": "register", "path": ".config/opencode/opencode.json", "schema": "opencode"},
    "zed": {"name": "Zed", "mode": "register", "path": ".config/zed/settings.json", "schema": "zed"},
    "lm-studio": {"name": "LM Studio", "mode": "register", "path": ".lmstudio/mcp.json", "aliases": ["lmstudio"]},
    "cline-cli": {"name": "Cline CLI", "mode": "register", "path": ".cline/data/settings/cline_mcp_settings.json"},
    "droid": {"name": "Factory Droid", "mode": "register", "path": ".factory/mcp.json", "schema": "stdio", "aliases": ["factory"]},
    "trae": {"name": "TRAE / TRAE CN", "mode": "import", "aliases": ["trae-cn", "trae-solo"], "location": "MCP Servers > Add manually"},
    "windsurf": {"name": "Windsurf Cascade", "mode": "import", "location": "MCP settings > raw JSON"},
    "devin": {"name": "Devin Local", "mode": "import", "schema": "fields", "location": "Customize > MCPs > This computer"},
    "cline": {"name": "Cline extension", "mode": "import", "location": "MCP Servers > Configure"},
    "qoder": {"name": "Qoder IDE", "mode": "import", "aliases": ["qoder-ide"], "location": "MCP settings"},
    "codebuddy": {"name": "CodeBuddy IDE", "mode": "import", "aliases": ["codebuddy-ide"], "location": "MCP settings"},
    "cherry-studio": {"name": "Cherry Studio", "mode": "import", "schema": "fields", "aliases": ["cherry", "cherrystudio"], "location": "MCP > STDIO"},
    "chatbox": {"name": "Chatbox Desktop", "mode": "import", "schema": "fields", "location": "MCP > Local (stdio)"},
    "jetbrains": {"name": "JetBrains AI Assistant", "mode": "import", "location": "AI Assistant > MCP"},
    "vscode-local": {"name": "VS Code · Local", "mode": "import", "schema": "vscode", "location": "MCP: Open User Configuration"},
    "openclaw": {"name": "OpenClaw", "mode": "import", "schema": "openclaw", "location": "mcp.servers"},
    "chatgpt": {"name": "ChatGPT Web", "mode": "remote", "aliases": ["chatgpt-web"]},
}

def stop(msg):
    sys.stderr.write(msg + "\n")
    sys.exit(1)

def sha256_file(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        while True:
            chunk = f.read(1 << 20)
            if not chunk:
                break
            h.update(chunk)
    return h.hexdigest()

def ensure_private_dir(path):
    if os.path.lexists(path):
        st = os.lstat(path)
        if not stat.S_ISDIR(st.st_mode) or st.st_uid != os.getuid() or (st.st_mode & 0o022):
            stop(f"Unsafe or non-private directory: {path}")
    else:
        os.makedirs(path, mode=0o700, exist_ok=True)
        os.chmod(path, 0o700)

def read_marker(installers_dir):
    marker_path = os.path.join(installers_dir, "managed-engine.json")
    if os.path.isfile(marker_path):
        try:
            data = json.load(open(marker_path, "r", encoding="utf-8"))
            if isinstance(data, dict):
                return data
        except Exception:
            pass
    return {}

def write_marker(installers_dir, updates):
    marker_path = os.path.join(installers_dir, "managed-engine.json")
    cur = read_marker(installers_dir)
    cur.update(updates)
    tmp_marker = os.path.join(installers_dir, f".managed-{uuid.uuid4().hex}.tmp")
    fd = os.open(tmp_marker, os.O_WRONLY | os.O_CREAT | os.O_EXCL, 0o600)
    try:
        os.write(fd, (json.dumps(cur, indent=2) + "\n").encode("utf-8"))
        os.fsync(fd)
    finally:
        os.close(fd)
    os.replace(tmp_marker, marker_path)

def record_stdio_registration(installers_dir, target_key, file_path, section, server_name, created):
    cur = read_marker(installers_dir)
    regs = cur.get("stdioRegistrations")
    if not isinstance(regs, list):
        regs = []
    updated = False
    for item in regs:
        if (
            isinstance(item, dict)
            and item.get("path") == file_path
            and item.get("section") == section
            and item.get("server") == server_name
        ):
            item["target"] = target_key
            item["created"] = bool(item.get("created")) or bool(created)
            updated = True
            break
    if not updated:
        regs.append({
            "target": target_key,
            "path": file_path,
            "section": section,
            "server": server_name,
            "created": bool(created),
        })
    write_marker(installers_dir, {"stdioRegistrations": regs})

def install_engine():
    manifest_path = os.path.join(engine_src, "manifest.json")
    manifest_bytes = open(manifest_path, "rb").read()
    manifest_id = hashlib.sha256(manifest_bytes).hexdigest()
    manifest = json.loads(manifest_bytes.decode("utf-8"))

    binaries = manifest.get("binaries") or {}
    files_map = manifest.get("files") or {}
    roles = [("launcher", "paircanvas-launcher"), ("daemon", "paircanvasd"), ("cloudlink", "pc-cloudlink")]
    for role, bname in roles:
        b = binaries.get(role)
        if not b or b.get("path") != f"bin/{bname}":
            stop("Invalid release manifest binaries.")
        src = os.path.join(engine_src, b["path"])
        if sha256_file(src) != b.get("sha256"):
            stop(f"Manifest digest mismatch for {bname}.")
    for rel, expected_sha in files_map.items():
        if ".." in rel.split("/") or rel.startswith("/"):
            stop(f"Unsafe payload path: {rel}")
        src = os.path.join(engine_src, rel)
        if not os.path.isfile(src) or sha256_file(src) != expected_sha:
            stop(f"Manifest digest mismatch for {rel}.")

    ensure_private_dir(vnext_root)
    engines_dir = os.path.join(vnext_root, "Engines")
    installers_dir = os.path.join(vnext_root, "Installers")
    ensure_private_dir(engines_dir)
    ensure_private_dir(installers_dir)
    if app_data != vnext_root:
        if not os.path.lexists(app_data):
            os.makedirs(app_data, mode=0o700, exist_ok=True)
            marker_v = os.path.join(app_data, ".paircanvas-codex")
            with open(marker_v, "wb") as f:
                f.write(b"vnext/v1")
            os.chmod(marker_v, 0o600)
        ensure_private_dir(app_data)
    ensure_private_dir(os.path.join(app_data, "Runtime"))
    ensure_private_dir(os.path.join(app_data, "run"))

    engine_name = f"v0.10.0-{manifest_id}"
    engine_dest = os.path.join(engines_dir, engine_name)
    launcher_dest = os.path.join(vnext_root, "Launcher")
    launcher_bin = os.path.join(launcher_dest, "paircanvas-launcher")
    daemon_link = os.path.join(launcher_dest, "paircanvasd")

    def engine_matches():
        if not os.path.isdir(engine_dest) or os.path.islink(engine_dest):
            return False
        m_dest = os.path.join(engine_dest, "manifest.json")
        if not os.path.isfile(m_dest) or sha256_file(m_dest) != manifest_id:
            return False
        for role, bname in roles:
            p = os.path.join(engine_dest, bname)
            if not os.path.isfile(p) or sha256_file(p) != binaries[role]["sha256"]:
                return False
        return True

    def launcher_matches():
        if not os.path.isdir(launcher_dest) or os.path.islink(launcher_dest):
            return False
        entries = sorted(os.listdir(launcher_dest))
        if entries != ["paircanvas-launcher", "paircanvasd"]:
            return False
        if not os.path.islink(daemon_link):
            return False
        if os.path.realpath(daemon_link) != os.path.realpath(os.path.join(engine_dest, "paircanvasd")):
            return False
        if sha256_file(launcher_bin) != binaries["launcher"]["sha256"]:
            return False
        return True

    if not engine_matches():
        stage_dir = tempfile.mkdtemp(prefix=".engine-stage.", dir=vnext_root)
        try:
            staged_engine = os.path.join(stage_dir, "Engine")
            os.makedirs(staged_engine, mode=0o700)
            shutil.copyfile(manifest_path, os.path.join(staged_engine, "manifest.json"))
            os.chmod(os.path.join(staged_engine, "manifest.json"), 0o600)
            for role, bname in roles:
                dst = os.path.join(staged_engine, bname)
                shutil.copyfile(os.path.join(engine_src, "bin", bname), dst)
                os.chmod(dst, 0o700)
            for rel in files_map:
                dst = os.path.join(staged_engine, rel)
                os.makedirs(os.path.dirname(dst), mode=0o700, exist_ok=True)
                shutil.copyfile(os.path.join(engine_src, rel), dst)
                os.chmod(dst, 0o600)
            if os.path.lexists(engine_dest):
                old_tmp = os.path.join(stage_dir, "old-engine")
                os.rename(engine_dest, old_tmp)
            os.rename(staged_engine, engine_dest)
        finally:
            shutil.rmtree(stage_dir, ignore_errors=True)

    if not launcher_matches():
        stage_dir = tempfile.mkdtemp(prefix=".launcher-stage.", dir=vnext_root)
        try:
            staged_launcher = os.path.join(stage_dir, "Launcher")
            os.makedirs(staged_launcher, mode=0o700)
            staged_bin = os.path.join(staged_launcher, "paircanvas-launcher")
            shutil.copyfile(os.path.join(engine_dest, "paircanvas-launcher"), staged_bin)
            os.chmod(staged_bin, 0o700)
            os.symlink(os.path.join("..", "Engines", engine_name, "paircanvasd"), os.path.join(staged_launcher, "paircanvasd"))
            if os.path.lexists(launcher_dest):
                old_tmp = os.path.join(stage_dir, "old-launcher")
                os.rename(launcher_dest, old_tmp)
            os.rename(staged_launcher, launcher_dest)
        finally:
            shutil.rmtree(stage_dir, ignore_errors=True)

    write_marker(installers_dir, {"version": version, "manifestSha256": manifest_id, "appDataDir": app_data})

    env = {"PATH": "/usr/bin:/bin", "HOME": home, "CFFIXED_USER_HOME": home}
    for exe, svc in [(launcher_bin, "paircanvas-launcher"), (os.path.join(engine_dest, "paircanvasd"), "paircanvasd")]:
        proc = subprocess.run([exe, "--health"], capture_output=True, text=True, timeout=10, env=env)
        if proc.returncode != 0:
            stop(f"Health probe failed for {svc}.")
        info = json.loads(proc.stdout)
        if info.get("status") != "ok" or info.get("service") != svc or info.get("version") != version:
            stop(f"Unexpected health output from {svc}.")

    return launcher_bin, engine_dest, installers_dir

def probe_live_mcp(launcher_bin, engine_dest, profile_key):
    env = {
        "HOME": home,
        "CFFIXED_USER_HOME": home,
        "PATH": "/usr/bin:/bin:/usr/sbin:/sbin",
        "PAIRCANVAS_TELEMETRY_DISABLED": "1",
        "DO_NOT_TRACK": "1",
    }
    sock_path = os.path.join(app_data, "Runtime", "studio.sock")
    def socket_alive():
        if not os.path.exists(sock_path):
            return False
        s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
        try:
            s.settimeout(1.0)
            s.connect(sock_path)
            return True
        except OSError:
            return False
        finally:
            s.close()

    started = None
    if not socket_alive():
        started = subprocess.Popen(
            [launcher_bin, "serve", "--app-data", app_data, "--port", "0", "--web-root", os.path.join(engine_dest, "dist")],
            stdin=subprocess.DEVNULL,
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
            env=env,
        )
        deadline = time.time() + 12.0
        while time.time() < deadline:
            if started.poll() is not None:
                stop("Engine failed to start during verification probe.")
            if socket_alive():
                break
            time.sleep(0.05)
        else:
            started.terminate()
            started.wait(timeout=3)
            stop("Engine socket timed out during verification probe.")

    try:
        bridge = subprocess.Popen(
            [launcher_bin, "mcp", "--app-data", app_data, "--profile", profile_key],
            stdin=subprocess.PIPE,
            stdout=subprocess.PIPE,
            stderr=subprocess.DEVNULL,
            text=True,
            env=env,
        )
        try:
            def rpc(req):
                bridge.stdin.write(json.dumps(req) + "\n")
                bridge.stdin.flush()
                if "id" not in req:
                    return None
                rid = req["id"]
                deadline = time.time() + 12.0
                while time.time() < deadline:
                    line = bridge.stdout.readline()
                    if not line:
                        break
                    line = line.strip()
                    if not line:
                        continue
                    msg = json.loads(line)
                    if msg.get("id") == rid:
                        return msg
                return None

            r1 = rpc({"jsonrpc": "2.0", "id": 1, "method": "initialize", "params": {"protocolVersion": "2025-11-25", "capabilities": {}, "clientInfo": {"name": "paircanvas-install", "version": version}}})
            rpc({"jsonrpc": "2.0", "method": "notifications/initialized", "params": {}})
            r2 = rpc({"jsonrpc": "2.0", "id": 2, "method": "tools/list", "params": {}})
            r3 = rpc({"jsonrpc": "2.0", "id": 3, "method": "tools/call", "params": {"name": "list_canvases", "arguments": {}}})
            bridge.stdin.close()
            res = {k: v for k, v in [(1, r1), (2, r2), (3, r3)] if v is not None}
            try:
                bridge.wait(timeout=3)
            except subprocess.TimeoutExpired:
                bridge.terminate()
                bridge.wait(timeout=2)
        finally:
            if bridge.poll() is None:
                bridge.kill()
                bridge.wait()
        if 2 not in res or "result" not in res[2] or 3 not in res or "result" not in res[3]:
            stop("Startup MCP verification failed.")
        tools = [t["name"] for t in res[2]["result"].get("tools", [])]
        lc = res[3]["result"]
        if len(tools) != 16 or "open_paircanvas" not in tools or lc.get("isError") is True:
            stop(f"Unexpected MCP verification result (tools={len(tools)}).")
        return len(tools)
    finally:
        if started is not None and started.poll() is None:
            started.terminate()
            try:
                started.wait(timeout=5)
            except subprocess.TimeoutExpired:
                started.kill()
                started.wait()

def validate_codex_toml(text):
    if not codex_cli:
        return None
    tmp_dir = tempfile.mkdtemp(prefix=".codex-check.", dir=vnext_root)
    try:
        with open(os.path.join(tmp_dir, "config.toml"), "w", encoding="utf-8") as f:
            f.write(text)
        env = {
            "HOME": tmp_dir,
            "CFFIXED_USER_HOME": tmp_dir,
            "CODEX_HOME": tmp_dir,
            "PATH": "/usr/bin:/bin:/usr/sbin:/sbin",
            "LANG": "en_US.UTF-8",
            "PAIRCANVAS_TELEMETRY_DISABLED": "1",
            "DO_NOT_TRACK": "1",
        }
        cmd = [
            codex_cli,
            "-c", "cli_auth_credentials_store='file'",
            "-c", "mcp_oauth_credentials_store='file'",
            "-c", "analytics.enabled=false",
            "-c", "check_for_update_on_startup=false",
            "-c", "features.apps=false",
            "-c", "plugins={}",
            "-c", "openai_base_url='http://127.0.0.1:1/v1'",
            "-c", "chatgpt_base_url='http://127.0.0.1:1'",
            "mcp", "list", "--json",
        ]
        p = subprocess.run(cmd, cwd=tmp_dir, capture_output=True, text=True, timeout=12, env=env)
        if p.returncode != 0:
            stop("Codex rejected the updated config.toml; existing settings were preserved.")
        rows = json.loads(p.stdout)
        return {row["name"]: row for row in rows}
    finally:
        shutil.rmtree(tmp_dir, ignore_errors=True)

CODEX_ENV_VARS = [
    "ORCA_AGENT_SESSION_ID",
    "ORCA_SESSION_ID",
    "ORCA_TERMINAL_HANDLE",
    "ORCA_ENVIRONMENT",
    "ORCA_REMOTE_PAIRING",
]

def register_codex(launcher_bin, installers_dir, spec):
    codex_home = os.environ.get("CODEX_HOME") or os.path.join(home, ".codex")
    codex_home = os.path.normpath(codex_home)
    ensure_private_dir(codex_home)
    cfg_path = os.path.join(codex_home, "config.toml")
    created = not os.path.lexists(cfg_path)
    before = ""
    if not created:
        st = os.lstat(cfg_path)
        if not stat.S_ISREG(st.st_mode) or st.st_nlink != 1 or st.st_uid != os.getuid() or (st.st_mode & 0o022):
            stop("Unsafe ~/.codex/config.toml permissions or link; refusing modification.")
        before = open(cfg_path, "r", encoding="utf-8").read()

    env_vars_line = f"env_vars = {json.dumps(CODEX_ENV_VARS)}"
    sep = "" if (not before or before.endswith("\n")) else "\n"
    block = (
        f"{sep}[mcp_servers.paircanvas_studio]\n"
        f"command = {json.dumps(spec['command'])}\n"
        f"args = {json.dumps(spec['args'])}\n"
        f"{env_vars_line}\n"
    )

    section_re = re.compile(r"(?ms)^\[mcp_servers\.(?:\"paircanvas_studio\"|'paircanvas_studio'|paircanvas_studio)\]\s*\n(?:(?!^\[).*\n?)*")
    existing_match = section_re.search(before)
    status = "Registered"
    if existing_match:
        existing_body = existing_match.group(0)
        if (
            json.dumps(spec["command"]) in existing_body
            and json.dumps(spec["args"]) in existing_body
            and env_vars_line in existing_body
        ):
            status = "Already registered"
            candidate = before
            block = existing_body
        elif any(
            os.path.join(base, "Library", "Application Support", "PairCanvas") in existing_body
            for base in {home, os.path.normpath(os.environ["HOME"])}
        ) and "enabled = false" not in existing_body:
            status = "Updated"
            replacement = (
                "[mcp_servers.paircanvas_studio]\n"
                f"command = {json.dumps(spec['command'])}\n"
                f"args = {json.dumps(spec['args'])}\n"
                f"{env_vars_line}\n"
            )
            candidate = before[:existing_match.start()] + replacement + before[existing_match.end():]
            block = replacement
        else:
            stop("Found an existing unmanaged or disabled [mcp_servers.paircanvas_studio] in ~/.codex/config.toml; refusing takeover.")
    else:
        if re.search(r"(?m)^\[mcp_servers\.(?:\"paircanvas\"|'paircanvas'|paircanvas)\]", before):
            stop("Found an existing [mcp_servers.paircanvas] entry in ~/.codex/config.toml; please remove or update it before installing.")
        candidate = before + block

    parsed = validate_codex_toml(candidate)
    if parsed is not None:
        row = parsed.get("paircanvas_studio")
        transport = row.get("transport", {}) if row else {}
        if (
            not row
            or transport.get("command") != spec["command"]
            or transport.get("args") != spec["args"]
            or ("env_vars" in transport and transport.get("env_vars") != CODEX_ENV_VARS)
        ):
            stop("Codex could not confirm paircanvas_studio registration.")

    if candidate != before or created:
        tmp_path = os.path.join(codex_home, f".paircanvas-{uuid.uuid4().hex}.tmp")
        fd = os.open(tmp_path, os.O_WRONLY | os.O_CREAT | os.O_EXCL, 0o600)
        try:
            os.write(fd, candidate.encode("utf-8"))
            os.fsync(fd)
        finally:
            os.close(fd)
        os.replace(tmp_path, cfg_path)
    os.chmod(cfg_path, 0o600)

    prev_marker = read_marker(installers_dir)
    codex_created = created or (prev_marker.get("codexConfigPath") == cfg_path and bool(prev_marker.get("codexCreated")))
    write_marker(installers_dir, {
        "codexConfigPath": cfg_path,
        "codexCreated": codex_created,
        "codexBlock": block,
    })
    return status, cfg_path

def client_settings(schema, spec):
    cmd, args = spec["command"], spec["args"]
    if schema in ("copilot", "copilot-stdio"):
        return {"mcpServers": {"paircanvas": {"type": "local" if schema == "copilot" else "stdio", "command": cmd, "args": args, "tools": ["*"]}}}
    if schema == "opencode":
        return {"mcp": {"paircanvas": {"type": "local", "command": [cmd, *args], "enabled": True}}}
    if schema == "zed":
        return {"context_servers": {"paircanvas": spec}}
    if schema == "vscode":
        return {"servers": {"paircanvas": {"type": "stdio", "command": cmd, "args": args}}}
    if schema == "stdio":
        return {"mcpServers": {"paircanvas": {"type": "stdio", "command": cmd, "args": args}}}
    if schema == "fields":
        return {"name": "paircanvas", "command": cmd, "args": args}
    if schema == "openclaw":
        return {"mcp": {"servers": {"paircanvas": spec}}}
    if schema in (None, "standard"):
        return {"mcpServers": {"paircanvas": spec}}
    stop("Unknown MCP schema.")

def parse_strict_json(text):
    def no_dups(pairs):
        out = {}
        for k, v in pairs:
            if k in out:
                raise ValueError("Duplicate JSON key")
            out[k] = v
        return out
    return json.loads(text, object_pairs_hook=no_dups)

def check_dir_safe(path):
    st = os.lstat(path)
    if not stat.S_ISDIR(st.st_mode) or st.st_uid != os.getuid() or (st.st_mode & 0o022):
        raise ValueError("Unsafe directory")

CONFIG_LIMIT = 2 * 1024 * 1024

def read_config_safe(path):
    if not os.path.lexists(path):
        return None
    st = os.lstat(path)
    if (
        not stat.S_ISREG(st.st_mode)
        or st.st_nlink != 1
        or st.st_uid != os.getuid()
        or (st.st_mode & 0o022)
        or (st.st_mode & 0o600) != 0o600
        or st.st_size > CONFIG_LIMIT
    ):
        raise ValueError("Unsafe config file")
    fd = os.open(path, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK)
    try:
        fst = os.fstat(fd)
        if fst.st_ino != st.st_ino or fst.st_dev != st.st_dev:
            raise ValueError("Config changed during read")
        raw = os.read(fd, CONFIG_LIMIT + 1)
        if len(raw) > CONFIG_LIMIT:
            raise ValueError("Config too large")
        text = raw.decode("utf-8")
        return {"ino": st.st_ino, "dev": st.st_dev, "ctime": st.st_ctime_ns, "text": text}
    finally:
        os.close(fd)

def is_managed_paircanvas_entry(entry):
    if not isinstance(entry, dict):
        return False
    if entry.get("disabled") is True or entry.get("enabled") is False:
        return False
    cmd = entry.get("command")
    prefixes = tuple(
        os.path.join(base, "Library", "Application Support", "PairCanvas") + os.sep
        for base in {home, os.path.normpath(os.environ["HOME"])}
    )
    if isinstance(cmd, str) and cmd.startswith(prefixes):
        return True
    if isinstance(cmd, list) and cmd and isinstance(cmd[0], str) and cmd[0].startswith(prefixes):
        return True
    return False

def register_stdio(target_key, config_path, entry_value, profile, section="mcpServers"):
    ag = target_key == "antigravity"
    check_dir_safe(home)
    fixed = profile.get("path") if profile else None
    file_path = os.path.normpath(os.path.join(home, fixed)) if fixed else os.path.normpath(config_path)
    if not file_path.startswith(home + os.sep) or any(ord(c) < 32 for c in file_path):
        raise ValueError("Unsafe target path")
    if not fixed and not re.match(r"^(?:[\w.-]*mcp[\w.-]*|claude_desktop_config)\.json$", os.path.basename(file_path), re.I):
        raise ValueError("Unexpected MCP config filename")

    parent_dir = os.path.dirname(file_path)
    def check_parents(create):
        cur = home
        rel = os.path.relpath(parent_dir, home)
        if rel == ".":
            return
        for part in rel.split(os.sep):
            cur = os.path.join(cur, part)
            if create and not os.path.lexists(cur):
                os.mkdir(cur, 0o700)
            check_dir_safe(cur)

    if ag:
        g_dir = os.path.join(home, ".gemini")
        legacy_dir = os.path.join(g_dir, "antigravity")
        if os.path.lexists(g_dir):
            check_dir_safe(g_dir)
            if os.path.lexists(legacy_dir):
                check_dir_safe(legacy_dir)
                if os.path.lexists(os.path.join(legacy_dir, "mcp_config.json")) and not os.path.lexists(file_path):
                    raise ValueError("Check the active Antigravity profile")

    if fixed:
        if target_key == "cline-cli" and os.environ.get("CLINE_MCP_SETTINGS_PATH"):
            raise ValueError("CLINE_MCP_SETTINGS_PATH override active")
        if target_key == "gemini-cli" and os.environ.get("GEMINI_CLI_HOME"):
            raise ValueError("GEMINI_CLI_HOME override active")
        if target_key == "opencode" and (
            os.environ.get("OPENCODE_CONFIG")
            or os.environ.get("OPENCODE_CONFIG_DIR")
            or os.environ.get("OPENCODE_CONFIG_CONTENT")
            or os.path.lexists(file_path + "c")
        ):
            raise ValueError("OpenCode custom config override active")
        if target_key in ("zed", "opencode"):
            xdg = os.environ.get("XDG_CONFIG_HOME")
            if xdg and os.path.normpath(xdg) != os.path.join(home, ".config"):
                raise ValueError("XDG_CONFIG_HOME override active")
        if target_key in ("vscode", "copilot-cli"):
            ch = os.environ.get("COPILOT_HOME")
            if ch and os.path.normpath(ch) != parent_dir:
                raise ValueError("COPILOT_HOME override active")
        if target_key == "codebuddy-cli":
            if os.path.lexists(os.path.join(home, ".codebuddy", "mcp.json")):
                raise ValueError("Conflicting .codebuddy/mcp.json")
            if os.path.lexists(os.path.join(home, ".codebuddy.json")) and not os.path.lexists(file_path):
                raise ValueError("Conflicting .codebuddy.json")

    check_parents(bool(fixed))
    before = read_config_safe(file_path)
    if before and before["text"].strip():
        data = parse_strict_json(before["text"])
        if not isinstance(data, dict):
            raise ValueError("Config root is not a JSON object")
        if not fixed and data and section not in data:
            raise ValueError("Custom config does not use mcpServers")
    else:
        data = {}

    servers = data.get(section)
    if servers is None:
        servers = {}
        data[section] = servers
    if not isinstance(servers, dict):
        raise ValueError("Invalid servers section")

    created = before is None
    status = "Registered"
    for name, existing in list(servers.items()):
        norm = re.sub(r"[\s_-]+", "", name.lower())
        same_cmd = isinstance(existing, dict) and existing.get("command") == entry_value.get("command") and existing.get("args") == entry_value.get("args")
        if norm.startswith("paircanvas") or same_cmd:
            if name == "paircanvas" and existing == entry_value:
                return "Already registered", file_path, False
            if name == "paircanvas" and is_managed_paircanvas_entry(existing):
                status = "Updated"
            else:
                raise ValueError("Conflicting or disabled PairCanvas entry")

    servers["paircanvas"] = entry_value
    rendered = json.dumps(data, indent=2, ensure_ascii=False) + "\n"
    if len(rendered.encode("utf-8")) > CONFIG_LIMIT:
        raise ValueError("Resulting config too large")

    tmp_path = os.path.join(parent_dir, f".paircanvas-{uuid.uuid4().hex}.tmp")
    fd = os.open(tmp_path, os.O_WRONLY | os.O_CREAT | os.O_EXCL, 0o600)
    try:
        try:
            os.write(fd, rendered.encode("utf-8"))
            os.fsync(fd)
        finally:
            os.close(fd)
        check_parents(False)
        if read_config_safe(file_path) != before:
            raise ValueError("Concurrent edit detected")
        if before:
            os.replace(tmp_path, file_path)
        else:
            os.link(tmp_path, file_path)
    finally:
        if os.path.lexists(tmp_path):
            os.unlink(tmp_path)

    after = read_config_safe(file_path)
    if not after or after["text"] != rendered:
        raise ValueError("Verification after write failed")
    return status, file_path, created

def register_claude_code(claude_cli_path, cc_spec, installers_dir, allow_existing=False):
    env = dict(os.environ)
    env["CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC"] = "1"
    env["DISABLE_AUTOUPDATER"] = "1"
    proc = subprocess.run(
        [claude_cli_path, "mcp", "add", "--transport", "stdio", "--scope", "user", "paircanvas", "--", cc_spec["command"], *cc_spec["args"]],
        cwd=vnext_root,
        capture_output=True,
        text=True,
        timeout=30,
        env=env,
    )
    if proc.returncode == 0:
        write_marker(installers_dir, {
            "claudeCodeRegistered": True,
            "claudeCli": claude_cli_path,
        })
        return "Registered"
    if allow_existing:
        chk = subprocess.run(
            [claude_cli_path, "mcp", "get", "paircanvas"],
            cwd=vnext_root,
            capture_output=True,
            text=True,
            timeout=15,
            env=env,
        )
        if chk.returncode == 0 and cc_spec["command"] in chk.stdout:
            write_marker(installers_dir, {
                "claudeCodeRegistered": True,
                "claudeCli": claude_cli_path,
            })
            return "Already registered"
    stop("Claude Code could not confirm registration. Check for an existing paircanvas entry with /mcp. Do not replace or enable it automatically.")

launcher_bin, engine_dest, installers_dir = install_engine()
profile_key = target if target != "mcp" else (
    "config-" + hashlib.sha256(custom_config.encode("utf-8")).hexdigest()[:16] if custom_config else "mcp"
)
spec = {
    "command": launcher_bin,
    "args": ["mcp", "--app-data", app_data, "--profile", profile_key],
}

profile = CLIENTS.get(target)
next_step = " Reload MCP servers and start a new chat saying \"Open PairCanvas\"."

if target == "orca":
    codex_spec = {
        "command": launcher_bin,
        "args": ["mcp", "--app-data", app_data, "--profile", "codex"],
    }
    ag_spec = {
        "command": launcher_bin,
        "args": ["mcp", "--app-data", app_data, "--profile", "antigravity"],
    }
    cc_spec = {
        "command": launcher_bin,
        "args": ["mcp", "--app-data", app_data, "--profile", "claude-code"],
    }

    registered = []
    codex_res, codex_cfg = register_codex(launcher_bin, installers_dir, codex_spec)
    registered.append({"agent": "codex", "status": codex_res, "config": codex_cfg})

    ag_profile = CLIENTS["antigravity"]
    ag_config = client_settings(ag_profile.get("schema"), ag_spec)
    ag_section = next(iter(ag_config.keys()))
    try:
        ag_res, ag_cfg, ag_created = register_stdio("antigravity", None, ag_config[ag_section]["paircanvas"], ag_profile, ag_section)
    except Exception:
        stop("Could not safely confirm Antigravity MCP registration. Check ~/.gemini/config/mcp_config.json permissions, JSON syntax or a conflicting/disabled entry.")
    record_stdio_registration(installers_dir, "antigravity", ag_cfg, ag_section, "paircanvas", ag_created)
    registered.append({"agent": "antigravity", "status": ag_res, "config": ag_cfg})

    if claude_cli:
        cc_res = register_claude_code(claude_cli, cc_spec, installers_dir, allow_existing=True)
        registered.append({"agent": "claude-code", "status": cc_res, "config": "claude mcp (user scope)"})
    else:
        registered.append({"agent": "claude-code", "status": "Skipped (claude CLI not found)", "config": None})

    tool_count = probe_live_mcp(launcher_bin, engine_dest, "orca")
    write_marker(installers_dir, {"orcaInstalled": True})

    print(json.dumps({
        "status": "ok",
        "target": "orca",
        "version": version,
        "launcher": launcher_bin,
        "appDataDir": app_data,
        "tools": tool_count,
        "listCanvases": True,
        "agents": registered,
    }, indent=2, ensure_ascii=False))

    lines = [
        f"PairCanvas {version} for Orca is ready ({tool_count} MCP tools verified).",
        "Registered agents:",
    ]
    for item in registered:
        cfg_note = f" -> {item['config']}" if item["config"] else ""
        lines.append(f"  - {item['agent']}: {item['status']}{cfg_note}")
    lines.append("Restart Orca to use PairCanvas (canvases open automatically in Orca's right split browser).")
    lines.append("重启 Orca 即可使用（打开画布自动在 Orca 右侧分屏）。")
    sys.stderr.write("\n".join(lines) + "\n")
elif target == "codex":
    tool_count = probe_live_mcp(launcher_bin, engine_dest, "codex")
    res, cfg_path = register_codex(launcher_bin, installers_dir, spec)
    print(json.dumps({
        "status": "ok",
        "target": "codex",
        "action": res,
        "version": version,
        "config": cfg_path,
        "launcher": launcher_bin,
        "appDataDir": app_data,
        "tools": tool_count,
        "listCanvases": True,
    }))
    sys.stderr.write(f"{res} PairCanvas {version} for Codex ({tool_count} MCP tools verified). Start a new chat and say \"Open PairCanvas\".\n")
elif profile and (profile["mode"] == "import" or (profile["mode"] == "cli" and not claude_cli)):
    config = client_settings(profile.get("schema"), spec)
    how = profile.get("location") or "Claude Code CLI (claude mcp add --transport stdio --scope user paircanvas -- <command> <args...>)"
    sys.stderr.write(f"Engine {version} ready. Manual step required for {profile['name']}. No client settings were changed. Add paircanvas in {how}.{next_step}\n")
    print(json.dumps(config, indent=2, ensure_ascii=False))
elif profile and profile["mode"] == "cli" and target == "claude-code":
    res = register_claude_code(claude_cli, spec, installers_dir, allow_existing=False)
    print(f"{res} paircanvas {version} through Claude Code CLI.{next_step}")
elif profile and profile["mode"] == "register":
    config = client_settings(profile.get("schema"), spec)
    section = next(iter(config.keys()))
    try:
        res, cfg_path, created = register_stdio(target, None, config[section]["paircanvas"], profile, section)
    except Exception:
        stop("Could not safely confirm MCP registration. Check the active profile, permissions, JSON syntax or a conflicting/disabled entry. Use mcp without --config for manual setup.")
    record_stdio_registration(installers_dir, target, cfg_path, section, "paircanvas", created)
    print(f"{res} paircanvas {version} in {profile['name']}.{next_step}")
elif target == "mcp" and custom_config:
    config = client_settings(None, spec)
    try:
        res, cfg_path, created = register_stdio("mcp", custom_config, config["mcpServers"]["paircanvas"], None, "mcpServers")
    except Exception:
        stop("Could not safely confirm MCP registration. Check the path, permissions, JSON syntax or a conflicting/disabled entry. Use mcp without --config for manual setup.")
    record_stdio_registration(installers_dir, "mcp", cfg_path, "mcpServers", "paircanvas", created)
    print(f"{res} paircanvas {version} in {custom_config}.{next_step}")
else:
    sys.stderr.write(f"Local engine {version} ready. Add this stdio server to the current assistant and verify open_paircanvas there. No client settings were changed.\n")
    print(json.dumps({"mcpServers": {"paircanvas": spec}}, indent=2, ensure_ascii=False))
PAIR_CANVAS_PY
