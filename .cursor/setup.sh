#!/usr/bin/env bash
# Idempotent install/bootstrap for the Cloud Agent environment.
#
# This project (ipfs/) is a 2018-era Create React App: react-scripts 1.1.4 /
# webpack 3, React 16.3, web3 1.0.0-beta.26, ipfs-api. That toolchain does not
# run on modern Node (webpack 3 breaks under Node 17+/OpenSSL 3, and several
# pinned deps use Node APIs removed after Node 10), so we install and use
# Node 10 via nvm.
set -eo pipefail

export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"

# Ensure nvm is available (the default Cloud Agent image ships it; install it
# as a fallback so the script is self-contained).
if [ ! -s "$NVM_DIR/nvm.sh" ]; then
  curl -fsSL https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash
fi

# nvm's script references unset vars; keep nounset off while sourcing/using it.
# shellcheck disable=SC1091
. "$NVM_DIR/nvm.sh"

nvm install 10

# Put Node 10 first on PATH so it wins over any other node on the image.
NODE10_BIN="$(dirname "$(nvm which 10)")"
export PATH="$NODE10_BIN:$PATH"
echo "Using node $(node -v) / npm $(npm -v) from $NODE10_BIN"

# A pinned dependency (frozeman/WebSocket-Node) is fetched over the git://
# protocol, which is blocked; rewrite it to https so npm can fetch it.
git config --global url."https://github.com/".insteadOf "git://github.com/"

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$REPO_ROOT/ipfs"

# --ignore-scripts skips native addon builds (sha3/scrypt/keccak/...). These
# do not compile on Node 10 with a modern toolchain and are not needed for the
# browser webpack build, so skipping them yields a fast, deterministic,
# lockfile-preserving install.
npm ci --ignore-scripts

echo "Install complete."
