#!/usr/bin/env bash
# =============================================================================
# scaffold-anchorflow.sh
#
# Generates the complete AnchorFlow monorepo structure in the CURRENT directory
# (or an optional target directory passed as the first argument).
#
# Usage:
#   chmod +x scaffold-anchorflow.sh
#   ./scaffold-anchorflow.sh              # scaffolds into ./anchorflow/
#   ./scaffold-anchorflow.sh /path/to/dir # scaffolds into the given path
# =============================================================================
set -euo pipefail

# ── helpers ───────────────────────────────────────────────────────────────────
GREEN='\033[0;32m'; YELLOW='\033[1;33m'; CYAN='\033[0;36m'; RESET='\033[0m'
info()    { echo -e "${CYAN}[anchorflow]${RESET} $*"; }
success() { echo -e "${GREEN}[anchorflow]${RESET} $*"; }
warn()    { echo -e "${YELLOW}[anchorflow]${RESET} $*"; }

# ── target directory ──────────────────────────────────────────────────────────
TARGET="${1:-$(pwd)/anchorflow}"

if [[ -d "$TARGET" && "$(ls -A "$TARGET" 2>/dev/null)" ]]; then
  warn "Directory '$TARGET' already exists and is not empty."
  read -r -p "  Continue anyway? [y/N] " confirm
  [[ "$confirm" =~ ^[Yy]$ ]] || { info "Aborted."; exit 0; }
fi

mkdir -p "$TARGET"
cd "$TARGET"
info "Scaffolding AnchorFlow monorepo at: $(pwd)"

# ── 1. directory tree ─────────────────────────────────────────────────────────
DIRS=(
  "apps/dashboard"
  "apps/mobile"
  "apps/api"
  "packages/sep-engine"
  "packages/compliance"
  "packages/liquidity"
  "packages/contracts"
  "packages/sdk"
  "packages/stellar-client"
  "packages/shared"
  "docs/whitepaper"
  "docs/architecture"
  "docs/guides"
  "docs/specs"
  "docs/rfcs"
  "docs/audits"
  "docs/api"
  "scripts"
  ".github/workflows"
  ".github/ISSUE_TEMPLATE"
)

info "Creating directories and .gitkeep files..."
for d in "${DIRS[@]}"; do
  mkdir -p "$d"
  touch "$d/.gitkeep"
done
success "Directories created (${#DIRS[@]} folders)"

# ── 2. README.md ──────────────────────────────────────────────────────────────
info "Writing README.md..."
cat > README.md << 'HEREDOC'
# AnchorFlow

> **Open source infrastructure for building and operating Stellar anchors.**

AnchorFlow is a complete open source toolkit that gives banks, fintechs, mobile money operators, and credit unions everything they need to become a Stellar anchor — without building custom infrastructure from scratch. It implements the full Stellar Ecosystem Proposal (SEP) standard suite, handles compliance and KYC, manages liquidity, and comes with a production-ready dashboard and mobile app out of the box.

Today, becoming a Stellar anchor requires months of custom engineering. AnchorFlow cuts that down to days.

---

## ⚡ The Problem

The Stellar anchor network is what makes Stellar useful for real people. Anchors are the on and off ramps — they hold fiat deposits and issue the equivalent asset on Stellar, and they redeem Stellar assets back to fiat when users want to cash out.

But becoming an anchor today is painful:

- There is no standard open source stack to build on
- Every anchor builds the same compliance, KYC, and SEP integration logic from scratch
- Small institutions like credit unions, microfinance banks, and mobile money operators cannot afford the engineering cost
- Existing partial solutions are either abandoned, poorly documented, or too opinionated to extend
- The result is that only well-funded companies become anchors, leaving entire corridors and currencies underserved

---

## 💡 What AnchorFlow Does

- **Full SEP implementation** — SEP-1, SEP-6, SEP-10, SEP-12, SEP-24, SEP-31, SEP-38 out of the box
- **KYC and compliance engine** — pluggable KYC provider integrations, AML screening, transaction monitoring
- **Liquidity management** — tools for managing anchor reserves, monitoring exposure, and rebalancing
- **Operator dashboard** — full web dashboard for anchor operators
- **Mobile app** — white-label mobile app for end users
- **Developer SDK** — TypeScript SDK for building custom integrations
- **Multi-currency support** — run multiple corridors from a single deployment
- **Monitoring and alerting** — built-in observability with metrics, logs, and alerts

---

## 📦 Monorepo Structure

```
anchorflow/
├── apps/
│   ├── dashboard/          # Operator web dashboard (Next.js)
│   ├── mobile/             # End user mobile app (React Native)
│   └── api/                # Core API server (Node.js / TypeScript)
├── packages/
│   ├── sep-engine/         # Full SEP standard implementations
│   ├── compliance/         # KYC, AML, and transaction monitoring
│   ├── liquidity/          # Liquidity management and reserve tooling
│   ├── contracts/          # Soroban smart contracts (Rust)
│   ├── sdk/                # Developer SDK (TypeScript)
│   ├── stellar-client/     # Shared Stellar/Horizon client
│   └── shared/             # Shared types, utilities, and constants
├── docs/
│   ├── whitepaper/
│   ├── architecture/
│   ├── guides/
│   ├── specs/
│   └── rfcs/
├── scripts/
│   ├── deploy.sh
│   ├── setup-testnet.sh
│   └── seed-data.sh
├── .github/
│   ├── workflows/
│   └── ISSUE_TEMPLATE/
├── turbo.json
├── package.json
├── Cargo.toml
├── docker-compose.yml
├── .env.example
├── CONTRIBUTING.md
├── LICENSE
└── README.md
```

## Quick Start

```bash
npm install
cp .env.example .env
docker compose up -d
npm run db:migrate
npm run dev
```

## License

[Apache 2.0](./LICENSE)
HEREDOC

# ── 3. CONTRIBUTING.md ────────────────────────────────────────────────────────
info "Writing CONTRIBUTING.md..."
cat > CONTRIBUTING.md << 'HEREDOC'
# Contributing to AnchorFlow

Thank you for your interest in contributing!

## Getting Started

1. Fork the repository and clone your fork.
2. Create a new branch: `git checkout -b feat/your-feature-name`
3. Install dependencies: `pnpm install`
4. Make your changes with tests.
5. Push and open a Pull Request against `main`.

## Development Setup

```bash
pnpm install
pnpm turbo build
pnpm turbo test
pnpm turbo lint
```

## Branch Naming

| Prefix      | Purpose                     |
|-------------|-----------------------------|
| `feat/`     | New feature                 |
| `fix/`      | Bug fix                     |
| `docs/`     | Documentation only          |
| `refactor/` | Refactoring, no feat/fix    |
| `chore/`    | Tooling, CI, dependencies   |

## Code Style

- **TypeScript**: ESLint + Prettier (config at root)
- **Rust**: `rustfmt` + `clippy`
- Commit messages follow [Conventional Commits](https://www.conventionalcommits.org/)

## Security

Do **not** open a public issue for security vulnerabilities.
Email **security@anchorflow.org** instead — we respond within 48 hours.

## License

By contributing, you agree your contributions will be licensed under Apache 2.0.
HEREDOC

# ── 4. LICENSE ────────────────────────────────────────────────────────────────
info "Writing LICENSE (Apache 2.0)..."
cat > LICENSE << 'HEREDOC'
                                 Apache License
                           Version 2.0, January 2004
                        http://www.apache.org/licenses/

   Copyright 2026 AnchorFlow Contributors

   Licensed under the Apache License, Version 2.0 (the "License");
   you may not use this file except in compliance with the License.
   You may obtain a copy of the License at

       http://www.apache.org/licenses/LICENSE-2.0

   Unless required by applicable law or agreed to in writing, software
   distributed under the License is distributed on an "AS IS" BASIS,
   WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or
   implied. See the License for the specific language governing
   permissions and limitations under the License.
HEREDOC

# ── 5. turbo.json ─────────────────────────────────────────────────────────────
info "Writing turbo.json..."
cat > turbo.json << 'HEREDOC'
{
  "$schema": "https://turbo.build/schema.json",
  "globalDependencies": ["**/.env.*local"],
  "pipeline": {
    "build": {
      "dependsOn": ["^build"],
      "outputs": ["dist/**", ".next/**", "!.next/cache/**"]
    },
    "dev": {
      "cache": false,
      "persistent": true
    },
    "test": {
      "dependsOn": ["^build"],
      "outputs": ["coverage/**"],
      "inputs": ["src/**", "test/**", "*.config.*"]
    },
    "db:migrate":  { "cache": false },
    "lint":        { "outputs": [] },
    "format":      { "outputs": [] },
    "typecheck":   { "dependsOn": ["^build"], "outputs": [] },
    "clean":       { "cache": false }
  }
}
HEREDOC

# ── 6. package.json ───────────────────────────────────────────────────────────
info "Writing package.json..."
cat > package.json << 'HEREDOC'
{
  "name": "anchorflow",
  "version": "0.1.0",
  "private": true,
  "description": "Open-source infrastructure toolkit for building and operating Stellar anchors",
  "license": "Apache-2.0",
  "repository": {
    "type": "git",
    "url": "https://github.com/anchorflow/anchorflow.git"
  },
  "packageManager": "pnpm@9.0.0",
  "engines": {
    "node": ">=20",
    "pnpm": ">=9"
  },
  "scripts": {
    "build":         "turbo run build",
    "dev":           "turbo run dev",
    "test":          "turbo run test",
    "lint":          "turbo run lint",
    "format":        "turbo run format",
    "typecheck":     "turbo run typecheck",
    "clean":         "turbo run clean && rimraf node_modules",
    "prepare":       "husky",
    "db:migrate":    "turbo run db:migrate --filter=api",
    "db:seed":       "bash scripts/seed-data.sh",
    "docker:up":     "docker compose up -d",
    "docker:down":   "docker compose down",
    "setup:testnet": "bash scripts/setup-testnet.sh",
    "deploy":        "bash scripts/deploy.sh"
  },
  "devDependencies": {
    "turbo":      "^2.0.0",
    "rimraf":     "^5.0.0",
    "husky":      "^9.0.0",
    "prettier":   "^3.0.0",
    "eslint":     "^9.0.0",
    "typescript": "^5.4.0"
  },
  "workspaces": [
    "apps/*",
    "packages/*"
  ]
}
HEREDOC

# ── 7. Cargo.toml ─────────────────────────────────────────────────────────────
info "Writing Cargo.toml..."
cat > Cargo.toml << 'HEREDOC'
[workspace]
members = [
    "packages/contracts",
    "packages/sdk",
    "packages/stellar-client",
]
resolver = "2"

[workspace.package]
version     = "0.1.0"
edition     = "2021"
authors     = ["AnchorFlow Contributors"]
license     = "Apache-2.0"
repository  = "https://github.com/anchorflow/anchorflow"
description = "Open-source infrastructure toolkit for building and operating Stellar anchors"

[workspace.dependencies]
soroban-sdk         = "21"
stellar-base        = "0.35"
tokio               = { version = "1", features = ["full"] }
serde               = { version = "1", features = ["derive"] }
serde_json          = "1"
anyhow              = "1"
thiserror           = "1"
tracing             = "0.1"
tracing-subscriber  = { version = "0.3", features = ["env-filter"] }

[profile.release]
opt-level     = 3
lto           = true
codegen-units = 1
strip         = true

[profile.release-with-logs]
inherits = "release"
strip    = false
HEREDOC

# ── 8. docker-compose.yml ─────────────────────────────────────────────────────
info "Writing docker-compose.yml..."
cat > docker-compose.yml << 'HEREDOC'
version: "3.9"

services:
  postgres:
    image: postgres:16-alpine
    container_name: anchorflow-postgres
    restart: unless-stopped
    env_file: .env
    environment:
      POSTGRES_USER:     ${POSTGRES_USER:-anchorflow}
      POSTGRES_PASSWORD: ${POSTGRES_PASSWORD:-anchorflow}
      POSTGRES_DB:       ${POSTGRES_DB:-anchorflow_dev}
    ports:
      - "5432:5432"
    volumes:
      - postgres_data:/var/lib/postgresql/data
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U $${POSTGRES_USER:-anchorflow}"]
      interval: 10s
      timeout: 5s
      retries: 5

  redis:
    image: redis:7-alpine
    container_name: anchorflow-redis
    restart: unless-stopped
    ports:
      - "6379:6379"
    volumes:
      - redis_data:/data
    healthcheck:
      test: ["CMD", "redis-cli", "ping"]
      interval: 10s
      timeout: 3s
      retries: 5

  stellar:
    image: stellar/quickstart:latest
    container_name: anchorflow-stellar
    restart: unless-stopped
    ports:
      - "8000:8000"
      - "8001:8001"
    command: ["--testnet", "--enable-soroban-rpc"]
    healthcheck:
      test: ["CMD", "curl", "-f", "http://localhost:8000"]
      interval: 15s
      timeout: 5s
      retries: 10
      start_period: 30s

  api:
    build:
      context: .
      dockerfile: apps/api/Dockerfile
    container_name: anchorflow-api
    restart: unless-stopped
    env_file: .env
    ports:
      - "3000:3000"
    depends_on:
      postgres: { condition: service_healthy }
      redis:    { condition: service_healthy }
      stellar:  { condition: service_healthy }

  dashboard:
    build:
      context: .
      dockerfile: apps/dashboard/Dockerfile
    container_name: anchorflow-dashboard
    restart: unless-stopped
    env_file: .env
    ports:
      - "3001:3001"
    depends_on:
      - api

volumes:
  postgres_data:
  redis_data:
HEREDOC

# ── 9. .env.example ───────────────────────────────────────────────────────────
info "Writing .env.example..."
cat > .env.example << 'HEREDOC'
# AnchorFlow — Environment Variables
# Copy this file to .env and fill in your values.
# Never commit .env to version control.

# App
NODE_ENV=development
LOG_LEVEL=debug

# API
API_PORT=3000
API_BASE_URL=http://localhost:3000

# Dashboard
DASHBOARD_PORT=3001
NEXT_PUBLIC_API_URL=http://localhost:3000

# Database (PostgreSQL)
POSTGRES_HOST=localhost
POSTGRES_PORT=5432
POSTGRES_USER=anchorflow
POSTGRES_PASSWORD=anchorflow
POSTGRES_DB=anchorflow_dev
DATABASE_URL=postgresql://anchorflow:anchorflow@localhost:5432/anchorflow_dev

# Cache / Queue (Redis)
REDIS_URL=redis://localhost:6379

# Stellar Network
STELLAR_NETWORK=testnet
STELLAR_HORIZON_URL=https://horizon-testnet.stellar.org
STELLAR_SOROBAN_RPC_URL=https://soroban-testnet.stellar.org
STELLAR_NETWORK_PASSPHRASE="Test SDF Network ; September 2015"

# Anchor Signing Keypair
ANCHOR_PUBLIC_KEY=
ANCHOR_SECRET_KEY=

# Asset
ASSET_CODE=USDC
ASSET_ISSUER=

# SEP-10 Web Authentication
SEP10_WEB_AUTH_DOMAIN=localhost:3000
SEP10_HOME_DOMAIN=localhost:3000
SEP10_JWT_SECRET=change-me-in-production

# KYC Provider (jumio | onfido | sumsub)
KYC_PROVIDER=jumio
JUMIO_API_TOKEN=
JUMIO_API_SECRET=
ONFIDO_API_TOKEN=
SUMSUB_APP_TOKEN=
SUMSUB_SECRET_KEY=

# AML Screening (chainalysis | elliptic | none)
AML_PROVIDER=none
CHAINALYSIS_API_KEY=
ELLIPTIC_API_KEY=

# Secrets — generate with: openssl rand -hex 32
SESSION_SECRET=
ENCRYPTION_KEY=

# Monitoring
SENTRY_DSN=
DATADOG_API_KEY=
HEREDOC

# ── 10. named scripts ─────────────────────────────────────────────────────────
info "Writing scripts/deploy.sh..."
cat > scripts/deploy.sh << 'HEREDOC'
#!/usr/bin/env bash
# deploy.sh — Deploy AnchorFlow to a target environment
# Usage: ./scripts/deploy.sh [staging|production]
set -euo pipefail
ENV="${1:-staging}"
echo "[deploy] Building for $ENV..."
npm run build
echo "[deploy] Building Docker images..."
docker compose -f docker-compose.yml build
# docker compose push
echo "[deploy] Running migrations..."
# npm run db:migrate --filter=api
echo "[deploy] ✅ Deployment to $ENV complete."
HEREDOC

info "Writing scripts/setup-testnet.sh..."
cat > scripts/setup-testnet.sh << 'HEREDOC'
#!/usr/bin/env bash
# setup-testnet.sh — Bootstrap a local Stellar testnet environment
set -euo pipefail
echo "[testnet] Starting Stellar Quickstart..."
if docker ps --format '{{.Names}}' | grep -q stellar-quickstart; then
  echo "[testnet] Already running — skipping."
else
  docker run -d --name stellar-quickstart -p 8000:8000 \
    stellar/quickstart:latest --testnet --enable-soroban-rpc
  sleep 10
fi
echo "[testnet] Funding via Friendbot..."
# Replace YOUR_PUBLIC_KEY with your anchor key
curl -s "https://friendbot.stellar.org?addr=YOUR_PUBLIC_KEY" | jq .
echo "[testnet] ✅ Testnet setup complete. Fill in .env with your keypair."
HEREDOC

info "Writing scripts/seed-data.sh..."
cat > scripts/seed-data.sh << 'HEREDOC'
#!/usr/bin/env bash
# seed-data.sh — Seed local dev database with test fixtures
set -euo pipefail
RESET=false
[[ "${1:-}" == "--reset" ]] && RESET=true
echo "[seed] Seeding AnchorFlow development database..."
$RESET && echo "[seed] Resetting database..." # npm run db:reset --filter=api
# npm run db:migrate --filter=api
# npm run db:seed:corridors --filter=api
# npm run db:seed:users --filter=api
# npm run db:seed:transactions --filter=api
echo "[seed] ✅ Done. Run: npm run dev"
HEREDOC

chmod +x scripts/deploy.sh scripts/setup-testnet.sh scripts/seed-data.sh

# ── 11. summary ───────────────────────────────────────────────────────────────
echo ""
success "✅ AnchorFlow monorepo scaffolded successfully!"
echo ""
echo "  📁 $(pwd)"
echo ""
find . -not -path './.git*' | sort | sed 's|[^/]*/|  |g; s|^\./||'
echo ""
echo "  Next steps:"
echo "  1. cd \"$TARGET\""
echo "  2. git init  (if not already a git repo)"
echo "  3. cp .env.example .env && fill in your values"
echo "  4. pnpm install"
echo "  5. npm run docker:up"
echo "  6. npm run db:migrate"
echo "  7. npm run dev"
