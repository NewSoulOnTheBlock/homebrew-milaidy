#!/usr/bin/env bash
# Compute SHA256 hashes for Homebrew formula and cask.
# Usage: ./compute-shas.sh [VERSION]
# Example: ./compute-shas.sh 2.0.0-alpha.84

set -euo pipefail

VERSION="${1:-2.0.0-alpha.84}"
VERSION="${VERSION#v}"

echo "Computing SHA256 hashes for v${VERSION}..."
echo ""

# npm tarball
NPM_URL="https://registry.npmjs.org/miladyai/-/miladyai-${VERSION}.tgz"
echo "=== npm tarball ==="
echo "URL: $NPM_URL"
NPM_SHA=$(curl -fsSL "$NPM_URL" | shasum -a 256 | awk '{print $1}')
echo "SHA256: $NPM_SHA"
echo ""

# macOS ARM64 DMG
ARM64_URL="https://github.com/milady-ai/milady/releases/download/v${VERSION}/canary-macos-arm64-Milady-canary.dmg"
echo "=== macOS ARM64 DMG ==="
echo "URL: $ARM64_URL"
ARM64_SHA=$(curl -fsSL "$ARM64_URL" | shasum -a 256 | awk '{print $1}')
echo "SHA256: $ARM64_SHA"
echo ""

# macOS x64 DMG
X64_URL="https://github.com/milady-ai/milady/releases/download/v${VERSION}/canary-macos-x64-Milady-canary.dmg"
echo "=== macOS x64 DMG ==="
echo "URL: $X64_URL"
X64_SHA=$(curl -fsSL "$X64_URL" | shasum -a 256 | awk '{print $1}')
echo "SHA256: $X64_SHA"
echo ""

echo "========================================="
echo "Formula (milaidy.rb):"
echo "  url: $NPM_URL"
echo "  sha256: $NPM_SHA"
echo ""
echo "Cask (milaidy.rb):"
echo "  version: $VERSION"
echo "  ARM64 sha256: $ARM64_SHA"
echo "  x64 sha256:   $X64_SHA"
echo "========================================="
