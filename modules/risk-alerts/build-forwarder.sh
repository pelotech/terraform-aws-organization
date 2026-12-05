#!/usr/bin/env bash
# Builds forwarder.zip (forwarder.mjs as index.mjs) byte-for-byte the same on
# any machine: fixed name, mode and mtime, no extra fields. Run it after
# editing forwarder.mjs and commit both; pre-commit fails if they differ.
set -euo pipefail

cd "$(dirname "$0")"
out="$PWD/forwarder.zip"
export TZ=UTC

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

cp forwarder.mjs "$tmp/index.mjs"
chmod 644 "$tmp/index.mjs"
touch -t 198001010000 "$tmp/index.mjs"

(cd "$tmp" && zip -q -X -D zip.zip index.mjs)
mv "$tmp/zip.zip" "$out"
