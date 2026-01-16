#!/bin/bash
# Fetch FlagCX source code for local testing

set -e

FLAGCX_VERSION="${1:-main}"
FLAGCX_REPO="https://github.com/FlagOpen/FlagCX.git"

echo "Fetching FlagCX version: $FLAGCX_VERSION"

if [ -d "flagcx-source" ]; then
    echo "Removing existing source..."
    rm -rf flagcx-source
fi

git clone --depth 1 --branch "$FLAGCX_VERSION" "$FLAGCX_REPO" flagcx-source
cd flagcx-source
git submodule update --init --recursive --depth 1

echo "Source fetched successfully to: $(pwd)"
echo ""
echo "Next steps:"
echo "  cd flagcx-source"
echo "  cp -r ../flagcx/debian ."
echo "  ./debian/build-in-container.sh nvidia"
