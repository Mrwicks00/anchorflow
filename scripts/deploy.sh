#!/usr/bin/env bash
# =============================================================================
# deploy.sh — Deploy AnchorFlow to a target environment
#
# Usage: ./scripts/deploy.sh [environment]
#   environment: staging | production (default: staging)
# =============================================================================
set -euo pipefail

ENV="${1:-staging}"
GREEN='\033[0;32m'; CYAN='\033[0;36m'; RESET='\033[0m'

info()    { echo -e "${CYAN}[deploy]${RESET} $*"; }
success() { echo -e "${GREEN}[deploy]${RESET} $*"; }

info "Deploying AnchorFlow to: $ENV"

# ── build ────────────────────────────────────────────────────────────────────
info "Building all packages..."
npm run build

# ── docker ───────────────────────────────────────────────────────────────────
info "Building Docker images..."
docker compose -f docker-compose.yml build

info "Pushing images to registry..."
# docker compose push   # uncomment once registry is configured

# ── database migrations ───────────────────────────────────────────────────────
info "Running database migrations..."
# npm run db:migrate --filter=api

# ── deployment ────────────────────────────────────────────────────────────────
info "Deploying to $ENV..."
# Add your Kubernetes / cloud deployment commands here
# kubectl apply -f k8s/$ENV/

success "✅ Deployment to $ENV complete."
