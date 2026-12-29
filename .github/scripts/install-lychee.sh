#!/usr/bin/env bash
set -euo pipefail

readonly version="v0.25.0"

if [[ "$(uname -s)" != "Linux" ]]; then
  printf 'Unsupported runner OS: %s (expected Linux)\n' "$(uname -s)" >&2
  exit 1
fi

case "$(uname -m)" in
  x86_64)
    readonly archive="lychee-x86_64-unknown-linux-gnu.tar.gz"
    readonly expected_sha256="740b9737c542a8fb3f78e1c56542b72963b510c7183c2af15730d6f050d6481f"
    ;;
  aarch64)
    readonly archive="lychee-aarch64-unknown-linux-gnu.tar.gz"
    readonly expected_sha256="1efac07014185d7e4b14e7f06348648694ecad6b52dcd0fe2478201773d70d8b"
    ;;
  *)
    printf 'Unsupported runner architecture: %s\n' "$(uname -m)" >&2
    exit 1
    ;;
esac

readonly runner_temp="${RUNNER_TEMP:-${TMPDIR:-/tmp}}"
readonly install_dir="$runner_temp/lychee/bin"
work_dir="$(mktemp -d "$runner_temp/lychee-download.XXXXXX")"
readonly work_dir
trap 'rm -rf "$work_dir"' EXIT

curl --proto '=https' --tlsv1.2 --fail --location --silent --show-error \
  --retry 2 --connect-timeout 10 --max-time 60 \
  --output "$work_dir/$archive" \
  "https://github.com/lycheeverse/lychee/releases/download/lychee-$version/$archive"

printf '%s  %s\n' "$expected_sha256" "$work_dir/$archive" | sha256sum --check --status || {
  printf 'Lychee %s release digest mismatch for %s\n' "$version" "$archive" >&2
  exit 1
}

tar --extract --gzip --no-same-owner --file "$work_dir/$archive" --directory "$work_dir"
lychee_binary="$(find "$work_dir" -type f -name lychee -print -quit)"
if [[ -z "$lychee_binary" || ! -s "$lychee_binary" ]]; then
  printf 'Verified Lychee binary is missing or empty\n' >&2
  exit 1
fi

install -D -m 0755 "$lychee_binary" "$install_dir/lychee"
if [[ -n "${GITHUB_PATH:-}" ]]; then
  printf '%s\n' "$install_dir" >> "$GITHUB_PATH"
fi
printf 'Installed Lychee %s with a verified SHA-256 digest (%s/lychee)\n' "$version" "$install_dir"
