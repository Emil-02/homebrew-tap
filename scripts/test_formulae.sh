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
  expected_version="$(sed -n 's/^[[:space:]]*version "\([^"]*\)"$/\1/p' "$f" | head -n 1)"
  if [[ -z "$expected_version" ]]; then
    echo "No version declared in $f" >&2
    exit 1
  fi

  echo "::group::$name"
  brew install --formula "$tap/$name"
  installed="$(brew list --versions "$tap/$name")"
  case "$installed" in
    "$name $expected_version"|"$tap/$name $expected_version")
      echo "Installed $name $expected_version"
      ;;
    *)
      echo "Version mismatch for $name: expected $expected_version, got ${installed:-not installed}" >&2
      exit 1
      ;;
  esac
  brew test "$tap/$name"
  brew uninstall --formula "$tap/$name"
  echo "::endgroup::"
done
