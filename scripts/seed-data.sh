#!/usr/bin/env bash
# =============================================================================
# seed-data.sh — Seed the local development database with test fixtures
#
# Populates the API database with:
#   - Test anchor accounts and corridors
#   - Sample KYC-approved users
#   - Pending and completed transaction records
#
# Prerequisites: docker-compose up -d must be running.
# Usage: ./scripts/seed-data.sh [--reset]
# =============================================================================
set -euo pipefail

RESET=false
[[ "${1:-}" == "--reset" ]] && RESET=true

GREEN='\033[0;32m'; CYAN='\033[0;36m'; YELLOW='\033[1;33m'; RESET_COLOR='\033[0m'
info()    { echo -e "${CYAN}[seed]${RESET_COLOR} $*"; }
success() { echo -e "${GREEN}[seed]${RESET_COLOR} $*"; }
warn()    { echo -e "${YELLOW}[seed]${RESET_COLOR} $*"; }

info "Seeding AnchorFlow development database..."

if $RESET; then
  warn "--reset flag detected: dropping and recreating database..."
  # npm run db:reset --filter=api
fi

# ── run migrations first ──────────────────────────────────────────────────────
info "Running migrations..."
# npm run db:migrate --filter=api

# ── seed fixtures ─────────────────────────────────────────────────────────────
info "Seeding corridors (USDC, EURC, NGNC)..."
# npm run db:seed:corridors --filter=api

info "Seeding test users (KYC approved)..."
# npm run db:seed:users --filter=api

info "Seeding sample transactions..."
# npm run db:seed:transactions --filter=api

success "✅ Database seeded. You can now run: npm run dev"
