#!/bin/sh
# PairCanvas marketplace bootstrap. No elevated permissions or login tasks.
set -eu
umask 077
export PATH=/usr/bin:/bin
if [ "$(uname -s)" != Darwin ] || [ "$(uname -m)" != arm64 ]; then
  echo '此试用版只支持 Apple 芯片 Mac。' >&2
  exit 1
fi
url='https://github.com/Shengxiang-cn/PairCanvas-Plugins/releases/download/v0.9.4-preview.2/PairCanvas-workbuddy-0.9.4-preview.2-mac-arm64.zip'
expected='f363ed18bac710e4195b316dcd7e6c687ef73ac8d7c5ed1c2bddb8ab3da35a5e'
host='workbuddy'
base="$HOME/Library/Application Support/PairCanvas/Packages"
mkdir -p "$base"
[ ! -L "$base" ] && [ "$(stat -f '%u' "$base")" = "$(id -u)" ] || exit 1
chmod 700 "$base"
package="$base/$expected"
[ ! -L "$package" ] || exit 1
if [ "${1:-}" = --prepare ]; then
  [ ! -d "$package/ready" ] || exit 0
  tmp=$(mktemp -d "$base/.download.XXXXXXXX")
  trap 'rm -rf "$tmp"' EXIT
  trap 'exit 1' HUP INT TERM
  if ! curl -q --fail --silent --show-error --location --proto '=https' --proto-redir '=https' --max-time 300 --connect-timeout 15 --max-filesize 104857600 --output "$tmp/plugin.zip" "$url"; then
    echo '无法下载本机插件，请从 PairCanvas 官网获取完整离线包。' >&2
    exit 1
  fi
  actual=$(shasum -a 256 "$tmp/plugin.zip" | cut -d' ' -f1)
  if [ "$expected" != "$actual" ]; then
    echo '插件校验失败，请重新安装。' >&2
    exit 1
  fi
  ditto -x -k "$tmp/plugin.zip" "$tmp/checked"
  [ -x "$tmp/checked/plugins/paircanvas-studio/runtime/node/bin/node" ] || exit 1
  mkdir -p "$package"
  [ ! -e "$package/ready" ] && [ ! -L "$package/ready" ] || exit 1
  mv "$tmp/checked" "$package/ready"
  exit 0
fi
# Multiple chats can open together. Serialize only the first download.
if [ ! -d "$package/ready" ]; then
  /usr/bin/lockf -k -t 320 "$package.lock" /bin/sh "$0" --prepare
fi
runtime="$package/ready/plugins/paircanvas-studio/runtime"
[ ! -L "$package" ] && [ ! -L "$package/ready" ] && [ -f "$runtime/server/main.mjs" ] || exit 1
exec "$runtime/node/bin/node" "$runtime/server/main.mjs" "$host"
