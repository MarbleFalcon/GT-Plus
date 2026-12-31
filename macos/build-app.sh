#!/bin/bash
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
rid="${1:-osx-arm64}"
dest="${2:-$root/dist/macos}"
case "$rid" in osx-arm64|osx-x64) ;; *) echo "Use osx-arm64 or osx-x64" >&2; exit 2;; esac
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
"${DOTNET:-dotnet}" publish "$root/src/GtPlus/GtPlus.csproj" -c Release -r "$rid" \
  --self-contained true -p:PublishSingleFile=false -o "$tmp/publish"
app="$tmp/GTPlus.app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources" "$dest"
cp -R "$tmp/publish/." "$app/Contents/MacOS/"
cp "$root/macos/Info.plist" "$app/Contents/Info.plist"
version="$(plutil -extract version raw -o - "$root/fork-version.json")"
plutil -replace CFBundleShortVersionString -string "$version" "$app/Contents/Info.plist"
plutil -replace CFBundleVersion -string "$version" "$app/Contents/Info.plist"
cp "$root/macos/GTPlus.icns" "$app/Contents/Resources/GTPlus.icns"
chmod +x "$app/Contents/MacOS/GtPlus"
codesign --force --deep --sign - "$app"
if [ -e "$dest/GTPlus.app" ]; then
  echo "Destination already exists: $dest/GTPlus.app" >&2
  exit 1
fi
ditto "$app" "$dest/GTPlus.app"
echo "$dest/GTPlus.app"
