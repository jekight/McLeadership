#!/bin/sh
# Run the installed Hugo with the Dart Sass version supported by Syna 0.18.0.
set -eu

project_dir=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
sass_version=1.108.2
tools_dir="$project_dir/.tools"
sass_dir="$tools_dir/dart-sass-$sass_version"

if ! command -v hugo >/dev/null 2>&1; then
  echo "Hugo is not installed. Install Hugo, then run this command again." >&2
  exit 1
fi

if [ ! -x "$sass_dir/sass" ]; then
  case "$(uname -s)" in
    Darwin) platform=macos ;;
    Linux) platform=linux ;;
    *) echo "This launcher supports macOS and Linux." >&2; exit 1 ;;
  esac
  case "$(uname -m)" in
    arm64|aarch64) arch=arm64 ;;
    x86_64|amd64) arch=x64 ;;
    *) echo "Unsupported processor architecture." >&2; exit 1 ;;
  esac
  mkdir -p "$tools_dir"
  download_dir=$(mktemp -d "$tools_dir/sass-download.XXXXXX")
  trap 'rm -rf "$download_dir"' EXIT
  trap 'exit 1' HUP INT TERM
  echo "Downloading Dart Sass $sass_version from the official Sass release..."
  curl --fail --location --show-error --retry 2 \
    "https://github.com/sass/dart-sass/releases/download/$sass_version/dart-sass-$sass_version-$platform-$arch.tar.gz" \
    --output "$download_dir/sass.tar.gz"
  tar -xzf "$download_dir/sass.tar.gz" -C "$download_dir"
  "$download_dir/dart-sass/sass" --version
  mv "$download_dir/dart-sass" "$sass_dir"
  rm -rf "$download_dir"
  trap - EXIT HUP INT TERM
fi

if [ "$("$sass_dir/sass" --version)" != "$sass_version" ]; then
  echo "The project-local Sass compiler does not match $sass_version." >&2
  exit 1
fi

export PATH="$sass_dir:$PATH"
cd "$project_dir"
exec hugo "$@"
