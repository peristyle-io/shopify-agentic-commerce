#!/usr/bin/env sh
# Builds the ZIP a store owner uploads to Claude or unpacks into any Agent
# Skills host: one folder, SKILL.md at its top.
# Sidekick takes no file: owners paste skills/shopify-agentic-commerce/sidekick.md.
set -eu
cd "$(dirname "$0")/.."

name=shopify-agentic-commerce
version=$(sed -n 's/^  version: "\(.*\)"$/\1/p' "skills/$name/SKILL.md")
out="${1:-dist/$name-$version.zip}"

mkdir -p "$(dirname "$out")"
rm -f "$out"
out_abs="$(cd "$(dirname "$out")" && pwd)/$(basename "$out")"
(cd skills && zip -qr "$out_abs" "$name" -x '*.DS_Store')
echo "$out_abs"
unzip -l "$out_abs"
