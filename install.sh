#!/bin/sh
# PairCanvas • Run only for the assistant the user asked to install into.
set -eu
umask 077
fail() { printf '%s\n' "$1" >&2; exit 1; }
unset CDPATH NODE_OPTIONS NODE_PATH
codex_path=$(command -v codex || true)
export PATH=/usr/bin:/bin
[ "$(uname -s)/$(uname -m)" = Darwin/arm64 ] || fail '本试用版需要 Apple 芯片 Mac 和原生 arm64 会话。'
[ "$(id -u)" != 0 ] || fail '请用普通用户安装，无需管理员权限。'
case "$HOME" in /*) ;; *) fail '缺少用户主目录。';; esac
[ "$#" = 1 ] || [ "$#" = 2 ] || fail '用法：/bin/sh install.sh codex 或 /bin/sh install.sh workbuddy。可追加已下载的 ZIP 路径。'
host=$1
case "$host" in
  codex)
    expected='683189b87889daa820724c8739b4a1f2febffe72fa8f8dbb0fec103c692f6392'
    cli=/Applications/ChatGPT.app/Contents/Resources/codex-cli/bin/codex
    if [ ! -x "$cli" ]; then cli=/Applications/Codex.app/Contents/Resources/codex; fi
    if [ ! -x "$cli" ]; then cli="$codex_path"; fi
    case "$cli" in /*) [ -x "$cli" ] || fail '请先安装 Codex 桌面端。';; *) fail '未找到 Codex，请先安装桌面端或官方 CLI。';; esac
    ;;
  workbuddy)
    expected='f363ed18bac710e4195b316dcd7e6c687ef73ac8d7c5ed1c2bddb8ab3da35a5e'
    cli=/Applications/WorkBuddy.app/Contents/Resources/app.asar.unpacked/cli/dist/codebuddy-lite-wb.mjs
    [ -f "$cli" ] || fail '未找到受支持的 WorkBuddy 桌面端，请通过插件面板手动安装。'
    ;;
  *) fail '请选择 codex 或 workbuddy，每次只安装一个助手。';;
esac
version='0.9.4-preview.2'
url='https://github.com/Shengxiang-cn/PairCanvas-Plugins/releases/download/v0.9.4-preview.2/'"PairCanvas-$host-$version-mac-arm64.zip"
base="$HOME/Library/Application Support/PairCanvas"
dir="$base/Installers/$host-$version"
for part in "$base" "$base/Installers" "$dir"; do
  [ ! -L "$part" ] || fail '安装目录包含符号链接，已停止。'
  mkdir -p "$part"
  [ "$(stat -f '%u' "$part")" = "$(id -u)" ] || fail '请核对安装目录的所有者。'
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
[ ! -L "$zip" ] || fail '缓存路径异常。'
if [ "$#" = 2 ]; then
  [ -f "$2" ] || fail '没有找到指定的 ZIP。'
  cp "$2" "$tmp/download.zip"
elif [ ! -f "$zip" ]; then
  echo "正在从 GitHub 下载 $host 完整包（约 72 MB）…"
  [ ! -L "$partial" ] || fail '续传路径异常。'
  if [ -f "$partial" ]; then
    [ "$(stat -f '%l' "$partial")" = 1 ] || fail '续传文件存在多个硬链接，已停止。'
    mv "$partial" "$tmp/download.zip"
  fi
  downloading=yes
  attempt=1
  while :; do
    if [ -s "$tmp/download.zip" ]; then
      echo "已下载 $(stat -f '%z' "$tmp/download.zip") 字节，正在从 GitHub 续传…"
    fi
    status=0
    http=$(curl -q -fsSL --proto '=https' --proto-redir '=https' --continue-at - \
      --speed-limit 49152 --speed-time 20 --max-time 300 --connect-timeout 15 \
      --max-filesize 104857600 --write-out '%{http_code}' -o "$tmp/download.zip" "$url") || status=$?
    if [ "$http" = 416 ]; then
      # A prior transfer may have finished just before the connection dropped.
      if [ -f "$tmp/download.zip" ] && [ "$(shasum -a 256 < "$tmp/download.zip" | cut -d' ' -f1)" = "$expected" ]; then break; fi
      echo '断点无效，正在从头下载…'
      status=33
    fi
    case "$status" in
      0) break ;;
      33|36) : > "$tmp/download.zip" ;; # Server does not support ranges
      5|6|7|16|18|22|28|35|52|55|56|92) ;;
      *) downloading=no; fail '下载失败，请检查网络和可用磁盘空间。' ;;
    esac
    [ "$attempt" -lt 4 ] || fail "下载中断。可重试同一命令续传，或手动下载后把 ZIP 路径作为第二个参数。$url"
    echo '连接中断或速度过低，正在重试…'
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
[ "$(shasum -a 256 < "$input" | cut -d' ' -f1)" = "$expected" ] || fail "SHA-256 不符，已停止。请从 GitHub 重新下载对应的 ZIP 后作为第二个参数传入。$url"
echo '完整包校验通过，正在检查插件状态…'
ditto -x -k "$input" "$tmp/verified"
node="$tmp/verified/plugins/paircanvas-studio/runtime/node/bin/node"
[ -x "$node" ] || fail '缺少可执行的 Node 运行环境。'
[ ! -L "$dir/install.lock" ] || fail '安装锁异常。'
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
        " 未完成 " +
        args.join(" ") +
        "。请在插件面板核对状态、权限及宿主版本，勿关闭系统保护。",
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
  stop("无法确认 " + host + " 的插件状态，请在插件面板核对，避免重复安装。");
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
      "已登记其他来源的同名市场。保留原配置，请在插件面板检查 paircanvas-preview。",
    );
  return true;
}
function verifyFiles(source, target) {
  if (!lstatSync(target, { throwIfNoEntry: false })?.isDirectory())
    stop("缺少插件目录，请在助手的插件面板核对安装位置。");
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
    stop("已有文件与发行包不同，已保留原文件并停止。");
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
    stop("未找到插件缓存，请在助手中核对安装结果。");
  verifyFiles(join(root, "plugins/paircanvas-studio"), target);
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
  const probe = spawnSync(
    join(target, "runtime/node/bin/node"),
    [join(target, "runtime/server/main.mjs"), host],
    {
      cwd: target,
      timeout: 20000,
      encoding: "utf8",
      env: { HOME: homedir(), PATH: "/usr/bin:/bin" },
      input:
        messages
          .map((message) => JSON.stringify({ jsonrpc: "2.0", ...message }))
          .join("\n") + "\n",
    },
  );
  if (probe.status === 0) {
    try {
      const results = probe.stdout
        .trim()
        .split("\n")
        .map((line) => JSON.parse(line));
      const tools = results.find((r) => r.id === 2)?.result?.tools;
      if (tools?.some((tool) => tool.name === "open_paircanvas")) {
        console.log(
          "已验证插件可启动，发现 " +
            tools.length +
            " 个工具，包括 open_paircanvas。",
        );
        return;
      }
    } catch {}
  }
  stop("已登记插件，但启动检查未通过。请核对系统与助手提示，勿绕过系统保护。");
}
function confirm(row) {
  if (
    !row ||
    row.enabled !== true ||
    row.version !== version ||
    (codex ? row.installed !== true : row.scope !== "user")
  ) {
    stop(
      "未确认本版本已在用户范围启用。请检查已有版本及启用状态，原设置保留。",
    );
  }
  checkTools(row);
  console.log(
    host +
      " 已确认安装并启用 " +
      id +
      " " +
      version +
      "。新开聊天说「打开 PairCanvas」，首次请本人选择并授权专用文件夹。",
  );
}
const previous = installed();
if (previous) {
  if (!verifyMarket()) stop("同名插件已存在，市场来源待核对。已保留原设置。");
  verifyFiles("verified", root);
  confirm(previous);
} else {
  const known = verifyMarket();
  if (existsSync("download.zip"))
    renameSync("download.zip", join(dir, "release.zip"));
  if (lstatSync(root, { throwIfNoEntry: false })) {
    verifyFiles("verified", root);
  } else {
    renameSync("verified", root);
    node = join(root, "plugins/paircanvas-studio/runtime/node/bin/node");
  }
  if (!known) {
    plugin("marketplace", "add", root);
    if (!verifyMarket()) stop("插件市场登记尚未确认。");
  }
  console.log("正在安装 " + id + "…");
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
PAIR_CANVAS_JS
