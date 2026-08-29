#!/usr/bin/env bash
# Starts the React development server (the workflow documented in README.md:
# "enter ipfs directory, and type npm start ... on http://localhost:3000").
set -eo pipefail

export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
# shellcheck disable=SC1091
. "$NVM_DIR/nvm.sh"

NODE10_BIN="$(dirname "$(nvm which 10)")"
export PATH="$NODE10_BIN:$PATH"

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$REPO_ROOT/ipfs"

# Bind to all interfaces so the dev server is reachable, and don't try to open
# a browser in a headless environment.
export BROWSER=none
export HOST=0.0.0.0
export PORT=3000
export CI=false

exec npm start
