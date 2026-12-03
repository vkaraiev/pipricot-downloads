#!/usr/bin/env bash
set -euo pipefail
[[ $(uname -m) == x86_64 ]] || { echo "Pipricot requires x86-64 CachyOS." >&2; exit 1; }
command -v pacman-key >/dev/null
if (( EUID != 0 )); then exec sudo bash "$0" "$@"; fi

base=https://github.com/vkaraiev/pipricot-downloads/releases
fingerprint=EE8C0EC3D3FBD87273A7AB891AC1ECA1C840E9D1
key=$(mktemp)
trap 'rm -f "$key"' EXIT
curl --fail --silent --show-error --location --proto '=https' \
  https://raw.githubusercontent.com/vkaraiev/pipricot-downloads/main/pipricot-release.asc -o "$key"
# Reject extra primary keys in the downloaded keyring.
actual=$(gpg --batch --quiet --show-keys --with-colons "$key" | awk -F: '$1=="pub"{primary=1} $1=="fpr" && primary {print $10; primary=0}')
[[ $actual == "$fingerprint" ]] || { echo "Unexpected release signing key." >&2; exit 1; }
pacman-key --add "$key"
pacman-key --lsign-key "$fingerprint"

if pacman-conf --repo-list | grep -Fxq pipricot; then
  servers=$(pacman-conf -r pipricot Server)
  [[ $servers == "$base/latest/download" ]] || { echo "An existing pipricot repository has a different address." >&2; exit 1; }
else
  cat >> /etc/pacman.conf <<CONFIG

[pipricot]
SigLevel = Required TrustedOnly
CacheServer = $base/download/packages
Server = $base/latest/download
CONFIG
fi
pacman -Syu --needed pipricot/pipricot
