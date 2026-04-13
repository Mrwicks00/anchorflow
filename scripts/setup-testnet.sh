#!/usr/bin/env bash
# =============================================================================
# setup-testnet.sh — Bootstrap a local Stellar testnet environment
#
# Sets up a Stellar Quickstart node and funds a testnet anchor account
# using Friendbot. Run this once before starting local development.
#
# Usage: ./scripts/setup-testnet.sh
# =============================================================================
set -euo pipefail

GREEN='\033[0;32m'; CYAN='\033[0;36m'; YELLOW='\033[1;33m'; RESET='\033[0m'
info()    { echo -e "${CYAN}[testnet]${RESET} $*"; }
success() { echo -e "${GREEN}[testnet]${RESET} $*"; }
warn()    { echo -e "${YELLOW}[testnet]${RESET} $*"; }

# ── config ────────────────────────────────────────────────────────────────────
HORIZON_URL="${STELLAR_HORIZON_URL:-https://horizon-testnet.stellar.org}"
NETWORK_PASSPHRASE="${STELLAR_NETWORK_PASSPHRASE:-Test SDF Network ; September 2015}"
ANCHOR_KEYPAIR_FILE=".anchor-testnet-keypair.json"

# ── 1. start stellar quickstart (docker) ─────────────────────────────────────
info "Starting Stellar Quickstart node..."
if docker ps --format '{{.Names}}' | grep -q stellar-quickstart; then
  warn "Stellar Quickstart already running — skipping."
else
  docker run -d \
    --name stellar-quickstart \
    -p 8000:8000 \
    stellar/quickstart:latest \
    --testnet \
    --enable-soroban-rpc
  info "Waiting for node to be ready..."
  sleep 10
fi

# ── 2. generate / load anchor keypair ────────────────────────────────────────
if [[ -f "$ANCHOR_KEYPAIR_FILE" ]]; then
  warn "Existing keypair found at $ANCHOR_KEYPAIR_FILE — reusing."
  PUBLIC_KEY=$(jq -r '.public_key' "$ANCHOR_KEYPAIR_FILE")
else
  info "Generating new anchor keypair..."
  # stellar keys generate anchor-testnet --network testnet --output-file "$ANCHOR_KEYPAIR_FILE"
  # PUBLIC_KEY=$(jq -r '.public_key' "$ANCHOR_KEYPAIR_FILE")
  warn "Install Stellar CLI and uncomment the keygen lines above."
  PUBLIC_KEY="YOUR_PUBLIC_KEY_HERE"
fi

# ── 3. fund via friendbot ─────────────────────────────────────────────────────
info "Funding anchor account via Friendbot..."
curl -s "https://friendbot.stellar.org?addr=${PUBLIC_KEY}" | jq .

# ── 4. verify ────────────────────────────────────────────────────────────────
info "Verifying account on Horizon..."
curl -s "${HORIZON_URL}/accounts/${PUBLIC_KEY}" | jq '.balances'

success "✅ Testnet setup complete. Anchor account: $PUBLIC_KEY"
info "Next: cp .env.example .env  and fill in ANCHOR_PUBLIC_KEY / ANCHOR_SECRET_KEY"
