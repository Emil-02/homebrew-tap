#!/usr/bin/env bash
# Install and test every formula in Formula/ from the working tree.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
tap="emil-02/local-test"

brew tap-new --no-git "$tap" >/dev/null
trap 'brew untap "$tap" >/dev/null 2>&1 || true' EXIT
tap_dir="$(brew --repository "$tap")"
cp "$root"/Formula/*.rb "$tap_dir/Formula/"

brew style "$tap_dir"/Formula/*.rb

for f in "$root"/Formula/*.rb; do
  name="$(basename "$f" .rb)"
  echo "::group::$name"
  brew install --formula "$tap/$name"
  brew test "$tap/$name"
  brew uninstall --formula "$tap/$name"
  echo "::endgroup::"
done
