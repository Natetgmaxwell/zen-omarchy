#!/usr/bin/env bash
# Update packaging/PKGBUILD.in to the newest upstream Zen Browser release.
# Usage: packaging/update-upstream-version.sh [version] [--force]
# Without a version, the latest GitHub release tag is used.
set -euo pipefail

REPO="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
PKGBUILD="$REPO/packaging/PKGBUILD.in"
version=""
force=0
for arg in "$@"; do
  case $arg in
    --force) force=1 ;;
    -*) echo "update-upstream-version: unknown option $arg" >&2; exit 2 ;;
    *) version=$arg ;;
  esac
done

if [[ -z $version ]]; then
  for cmd in curl jq; do
    command -v "$cmd" >/dev/null || { echo "missing: $cmd" >&2; exit 1; }
  done
  version="$(
    curl -fsSL https://api.github.com/repos/zen-browser/desktop/releases/latest |
      jq -r '.tag_name // empty'
  )"
fi
version=${version#v}
[[ -n $version ]] || { echo "update-upstream-version: could not determine upstream version" >&2; exit 1; }

current="$(sed -n 's/^pkgver=//p' "$PKGBUILD")"
if [[ $version == "$current" && $force -ne 1 ]]; then
  printf 'Zen Omarchy already tracks upstream %s\n' "$version"
  exit 0
fi

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
base="https://github.com/zen-browser/desktop/releases/download/$version"
for arch in x86_64 aarch64; do
  url="$base/zen.linux-$arch.tar.xz"
  printf 'Downloading %s\n' "$url" >&2
  curl -fsSL --retry 3 --retry-delay 2 -o "$tmp/$arch.tar.xz" "$url"
done
sum_x86="$(sha256sum "$tmp/x86_64.tar.xz" | cut -d' ' -f1)"
sum_arm="$(sha256sum "$tmp/aarch64.tar.xz" | cut -d' ' -f1)"

python3 - "$PKGBUILD" "$version" "$sum_x86" "$sum_arm" <<'PY'
import sys
from pathlib import Path

path = Path(sys.argv[1])
version, sum_x86, sum_arm = sys.argv[2:5]
text = path.read_text(encoding="utf-8")
lines = []
seen = {"pkgver": False, "x86": False, "arm": False}
for line in text.splitlines():
    if line.startswith("pkgver="):
        line = f"pkgver={version}"
        seen["pkgver"] = True
    elif line.startswith("sha256sums_x86_64="):
        line = f"sha256sums_x86_64=('{sum_x86}')"
        seen["x86"] = True
    elif line.startswith("sha256sums_aarch64="):
        line = f"sha256sums_aarch64=('{sum_arm}')"
        seen["arm"] = True
    lines.append(line)
missing = [key for key, found in seen.items() if not found]
if missing:
    raise SystemExit("update-upstream-version: missing PKGBUILD fields: " + ", ".join(missing))
path.write_text("\n".join(lines) + "\n", encoding="utf-8")
PY
printf 'Updated PKGBUILD to Zen %s\n' "$version"
