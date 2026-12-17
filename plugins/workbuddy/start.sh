#!/bin/sh
# PairCanvas marketplace bootstrap. No elevated permissions or login tasks.
set -eu
umask 077
export PATH=/usr/bin:/bin
if [ "$(uname -s)" != Darwin ] || [ "$(uname -m)" != arm64 ]; then
  echo 'This preview requires a Mac with Apple silicon.' >&2
  exit 1
fi
url='https://github.com/Shengxiang-cn/PairCanvas-Plugins/releases/download/v0.9.4-preview.3/PairCanvas-workbuddy-0.9.4-preview.3-mac-arm64.zip'
expected='fd71949b39df110b8ea70cf3471532c097663c8bae5712a7ddf401f341a007db'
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
    echo 'Unable to download the plugin. Download the full ZIP from PairCanvas on GitHub.' >&2
    exit 1
  fi
  actual=$(shasum -a 256 "$tmp/plugin.zip" | cut -d' ' -f1)
  if [ "$expected" != "$actual" ]; then
    echo 'Verification failed. Reinstall from the official release.' >&2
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
