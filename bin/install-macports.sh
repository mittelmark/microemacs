#!/bin/bash

set -euo pipefail

macos_major="$(sw_vers -productVersion | cut -d. -f1)"

case "${macos_major}" in
    27) macos_label="27-GoldenGate" ;;
    26) macos_label="26-Tahoe" ;;
    15) macos_label="15-Sequoia" ;;
    14) macos_label="14-Sonoma" ;;
    13) macos_label="13-Ventura" ;;
    12) macos_label="12-Monterey" ;;
    11) macos_label="11-BigSur" ;;
    10) macos_label="10-Catalina" ;;
    *) echo "Unsupported macOS major version: ${macos_major}" >&2; exit 1 ;;
esac

release_json="$(mktemp)"
trap 'rm -f "${release_json}"' EXIT
curl -fsSL https://api.github.com/repos/macports/macports-base/releases/latest >"${release_json}"

macports_url="$(
    python3 - "${release_json}" "${macos_label}" <<'PY'
import json
import sys

with open(sys.argv[1], "r", encoding="utf-8") as stream:
    release = json.load(stream)

suffix = "-" + sys.argv[2] + ".pkg"
for asset in release["assets"]:
    name = asset["name"]
    if name.startswith("MacPorts-") and name.endswith(suffix):
        print(asset["browser_download_url"])
        break
else:
    raise SystemExit("MacPorts package not found for " + sys.argv[2])
PY
)"

pkg="/tmp/$(basename "${macports_url}")"
curl -fL --retry 3 --retry-delay 5 -o "${pkg}" "${macports_url}"
sudo installer -pkg "${pkg}" -target /
rm -f "${pkg}"

export PATH="/opt/local/bin:/opt/local/sbin:${PATH}"
sudo /opt/local/bin/port -v selfupdate
sudo /opt/local/bin/port install git curl coreutils fontconfig pkgconfig gcc15 ncurses Xft2 openssl xorg-libX11

