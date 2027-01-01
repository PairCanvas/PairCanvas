#!/bin/sh
# PairCanvas v0.10.0-alpha.1 marketplace bootstrap. Pure macOS tools, zero Node dependency.
set -eu
umask 077
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
if [ "$(uname -s)" != Darwin ] || [ "$(uname -m)" != arm64 ]; then
  echo 'This preview requires a Mac with Apple silicon.' >&2
  exit 1
fi
url='https://github.com/PairCanvas/PairCanvas/releases/download/v0.10.0-alpha.1/PairCanvas-v0.10.0-alpha.1-mac-arm64.zip'
expected='793236c1844f68221e995957842201623ca42344bd284638a8b06ceb26d5dd3e'
host='workbuddy'
tag='v0.10.0-alpha.1'
team_ou='H7BC6J5SQ4'

verify_bin() {
  req="anchor apple generic and identifier \"com.paircanvas.$2\" and certificate leaf[subject.OU] = \"$team_ou\" and certificate 1[field.1.2.840.113635.100.6.2.6] exists and certificate leaf[field.1.2.840.113635.100.6.1.13] exists"
  /usr/bin/codesign --verify --strict -R="$req" "$1" 2>/dev/null
}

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
  /usr/bin/ditto -x -k "$tmp/plugin.zip" "$tmp/checked"
  eng="$tmp/checked/PairCanvas-$tag/Engine"
  [ -x "$eng/bin/paircanvas-launcher" ] && [ -x "$eng/bin/paircanvasd" ] && [ -x "$eng/bin/pc-cloudlink" ] || exit 1
  verify_bin "$eng/bin/paircanvas-launcher" paircanvas-launcher || exit 1
  verify_bin "$eng/bin/paircanvasd" paircanvasd || exit 1
  verify_bin "$eng/bin/pc-cloudlink" pc-cloudlink || exit 1
  mkdir -p "$package"
  [ ! -e "$package/ready" ] && [ ! -L "$package/ready" ] || exit 1
  mv "$tmp/checked" "$package/ready"
  exit 0
fi

# Multiple chats can open together. Serialize only the first download.
if [ ! -d "$package/ready" ]; then
  /usr/bin/lockf -k -t 320 "$package.lock" /bin/sh "$0" --prepare
fi

engine="$package/ready/PairCanvas-$tag/Engine"
[ ! -L "$package" ] && [ ! -L "$package/ready" ] && [ -x "$engine/bin/paircanvas-launcher" ] || exit 1

vnext="$HOME/Library/Application Support/PairCanvas/vnext"
sock="$vnext/Runtime/studio.sock"
if [ "${#sock}" -lt 104 ]; then
  app_data="$vnext"
else
  app_data="$HOME/.pc"
fi
mkdir -p "$app_data/Runtime" "$app_data/run"
exec "$engine/bin/paircanvas-launcher" mcp --app-data "$app_data" --profile "$host"
