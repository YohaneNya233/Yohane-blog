#!/usr/bin/env bash

set -euo pipefail

GO_VERSION="1.27.5"
HUGO_VERSION="0.172.2"
DART_SASS_VERSION="1.109.0"
TOOLS_DIR="${HOME}/.local"
TEMP_DIR="$(mktemp -d)"

cleanup() {
  rm -rf "${TEMP_DIR}"
}
trap cleanup EXIT

mkdir -p "${TOOLS_DIR}/hugo"

echo "Installing Dart Sass ${DART_SASS_VERSION}..."
curl -fsSL "https://github.com/sass/dart-sass/releases/download/${DART_SASS_VERSION}/dart-sass-${DART_SASS_VERSION}-linux-x64.tar.gz" -o "${TEMP_DIR}/dart-sass.tar.gz"
tar -C "${TOOLS_DIR}" -xf "${TEMP_DIR}/dart-sass.tar.gz"
export PATH="${TOOLS_DIR}/dart-sass:${PATH}"

echo "Installing Go ${GO_VERSION}..."
curl -fsSL "https://go.dev/dl/go${GO_VERSION}.linux-amd64.tar.gz" -o "${TEMP_DIR}/go.tar.gz"
tar -C "${TOOLS_DIR}" -xf "${TEMP_DIR}/go.tar.gz"
export PATH="${TOOLS_DIR}/go/bin:${PATH}"

echo "Installing Hugo ${HUGO_VERSION}..."
curl -fsSL "https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}/hugo_${HUGO_VERSION}_linux-amd64.tar.gz" -o "${TEMP_DIR}/hugo.tar.gz"
tar -C "${TOOLS_DIR}/hugo" -xf "${TEMP_DIR}/hugo.tar.gz"
export PATH="${TOOLS_DIR}/hugo:${PATH}"

go version
hugo version
hugo --gc "$@"
