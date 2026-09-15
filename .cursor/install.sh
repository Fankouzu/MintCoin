#!/usr/bin/env bash
# Idempotent setup for the MintCoin Truffle/Solidity project.
set -euo pipefail

cd "$(dirname "$0")/.."

npm install

# Truffle 5.0.22 downloads solc from URLs that no longer resolve
# (solc-bin.ethereum.org / relay.trufflesuite.com). Pre-seed the compiler
# cache with solc 0.5.8 from the current Solidity binaries host so that
# `truffle compile` works offline against a hardcoded, dead default.
SOLC_FILE="soljson-v0.5.8+commit.23d335f2.js"
SOLC_CACHE_DIR="${HOME}/.config/truffle/compilers/node_modules"
mkdir -p "${SOLC_CACHE_DIR}"
if [ ! -s "${SOLC_CACHE_DIR}/${SOLC_FILE}" ]; then
  curl -fsSL -o "${SOLC_CACHE_DIR}/${SOLC_FILE}" \
    "https://binaries.soliditylang.org/bin/${SOLC_FILE}"
fi

npx truffle compile
