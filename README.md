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

Millions of people in Nigeria, Ghana, Kenya, Philippines, Indonesia, and dozens of other countries are cut off from Stellar's benefits because there is no anchor serving their currency. The engineering barrier is the bottleneck. AnchorFlow removes it.

---

## 💡 What AnchorFlow Does

AnchorFlow is a production-ready, fully open source anchor infrastructure stack. An institution can deploy AnchorFlow, configure it for their currency and compliance requirements, and be live on Stellar in days instead of months.

AnchorFlow provides:

- **Full SEP implementation** — SEP-1, SEP-6, SEP-10, SEP-12, SEP-24, SEP-31, SEP-38 out of the box
- **KYC and compliance engine** — pluggable KYC provider integrations, AML screening, transaction monitoring
- **Liquidity management** — tools for managing anchor reserves, monitoring exposure, and rebalancing liquidity pools
- **Operator dashboard** — a full web dashboard for anchor operators to monitor transactions, manage users, handle exceptions, and view analytics
- **Mobile app** — a white-label mobile app that anchor operators can brand and deploy for their end users
- **Developer SDK** — a TypeScript SDK for building custom integrations and extending AnchorFlow
- **Multi-currency support** — run multiple currency corridors from a single AnchorFlow deployment
- **Monitoring and alerting** — built-in observability with metrics, logs, and alerts

---

## 🏗️ Architecture

```
┌─────────────────────────────────────────────────────────────────────┐
│                         AnchorFlow                                  │
│                                                                     │
│  ┌──────────────────┐              ┌──────────────────────────────┐ │
│  │   Mobile App     │              │     Operator Dashboard       │ │
│  │  (React Native)  │              │         (Next.js)            │ │
│  └────────┬─────────┘              └──────────────┬───────────────┘ │
│           │                                       │                 │
│           └──────────────────┬────────────────────┘                 │
│                              │                                      │
│                              ▼                                      │
│                   ┌─────────────────────┐                           │
│                   │      Core API       │                           │
│                   │    (Node.js)        │                           │
│                   └──────────┬──────────┘                           │
│                              │                                      │
│        ┌─────────────────────┼─────────────────────┐               │
│        │                     │                     │               │
│        ▼                     ▼                     ▼               │
│ ┌─────────────┐    ┌──────────────────┐   ┌──────────────────┐    │
│ │  Compliance │    │    Liquidity     │   │   SEP Engine     │    │
│ │   Engine    │    │    Manager       │   │                  │    │
│ │             │    │                  │   │ SEP-6, SEP-24    │    │
│ │ - KYC       │    │ - reserves       │   │ SEP-31, SEP-38   │    │
│ │ - AML       │    │ - rebalancing    │   │ SEP-10, SEP-12   │    │
│ │ - screening │    │ - exposure       │   │                  │    │
│ └─────────────┘    └──────────────────┘   └──────────────────┘    │
│                              │                                      │
│                              ▼                                      │
│                   ┌─────────────────────┐                           │
│                   │   Stellar Network   │                           │
│                   │                     │                           │
│                   │  Horizon • Soroban  │                           │
│                   └─────────────────────┘                           │
└─────────────────────────────────────────────────────────────────────┘
```

---

## 📦 Monorepo Structure

AnchorFlow is a monorepo managed with Turborepo. Everything lives in one repository.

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

---

## 🗂️ Packages

### `apps/api`
The core API server that powers everything. Implements the SEP endpoint suite, handles user authentication via SEP-10, coordinates between the compliance engine and liquidity manager, and exposes internal APIs consumed by the dashboard and mobile app.

### `apps/dashboard`
The operator-facing web dashboard. Anchor operators use this to monitor all transactions in real time, manage user accounts and KYC status, handle flagged transactions, configure corridor settings, and view analytics on transaction volume, fees earned, and liquidity health.

### `apps/mobile`
A white-label mobile app for end users. Anchor operators can brand this with their own name and logo and deploy it to their users. Handles deposit and withdrawal flows, transaction history, KYC document submission, and account management.

### `packages/sep-engine`
The heart of AnchorFlow. A complete, tested implementation of the Stellar SEP standards that anchors are required to support:

| SEP | Description |
|---|---|
| SEP-1 | Stellar TOML — anchor metadata and service discovery |
| SEP-6 | Deposit and withdrawal API |
| SEP-10 | Stellar web authentication |
| SEP-12 | KYC API |
| SEP-24 | Hosted deposit and withdrawal |
| SEP-31 | Cross-border payments API |
| SEP-38 | Anchor RFQ (request for quote) |

### `packages/compliance`
The KYC and AML engine. Pluggable architecture supports multiple KYC providers out of the box (Jumio, Onfido, Sumsub) and can be extended with custom providers. Handles document verification, liveness checks, sanctions screening, PEP screening, and ongoing transaction monitoring.

### `packages/liquidity`
Tools for managing an anchor's Stellar reserve balances. Monitors issued asset supply against held reserves, alerts when exposure limits are approached, provides rebalancing recommendations, and integrates with Stellar DEX for automated liquidity operations.

### `packages/contracts`
Soroban smart contracts for on-chain anchor operations — asset issuance authorization, multi-sig treasury management, and automated compliance enforcement at the contract level.

### `packages/sdk`
The AnchorFlow TypeScript SDK. Allows developers to build custom integrations on top of AnchorFlow, extend it with custom business logic, or embed anchor functionality directly into their own applications.

### `packages/stellar-client`
A shared Stellar and Horizon client used across all packages. Handles connection management, retry logic, fee estimation, transaction submission, and event streaming from the Stellar network.

---

## 🗺️ Roadmap

### Phase 1 — Foundation `(Current)`
- [ ] Monorepo setup and CI/CD pipeline
- [ ] SEP-1 and SEP-10 implementation
- [ ] Core API server scaffold
- [ ] Basic operator dashboard
- [ ] Stellar client package
- [ ] Docker compose for local development
- [ ] Testnet deployment scripts

### Phase 2 — Core SEP Suite
- [ ] SEP-6 deposit and withdrawal flows
- [ ] SEP-12 KYC API
- [ ] SEP-24 hosted deposit and withdrawal UI
- [ ] First KYC provider integration (Jumio)
- [ ] Basic compliance engine
- [ ] Transaction monitoring dashboard
- [ ] Mobile app MVP

### Phase 3 — Advanced Features
- [ ] SEP-31 cross-border payment flows
- [ ] SEP-38 RFQ implementation
- [ ] Liquidity management dashboard
- [ ] AML screening integration
- [ ] Multi-currency corridor support
- [ ] Soroban contracts for asset management
- [ ] White-label mobile app theming system

### Phase 4 — Production Readiness
- [ ] External security audit
- [ ] Full test coverage across all packages
- [ ] Performance testing and optimization
- [ ] Compliance documentation for regulated institutions
- [ ] One-click cloud deployment (AWS, GCP, Azure)
- [ ] Managed hosting option for small institutions
- [ ] Anchor certification program

### Phase 5 — Ecosystem
- [ ] AnchorFlow grants program
- [ ] Anchor network directory
- [ ] Cross-anchor liquidity sharing protocol
- [ ] Regulatory compliance templates for key markets
- [ ] Integration marketplace for KYC and banking providers

---

## 🤝 Contributing

AnchorFlow is built entirely in public by the open source community. We especially need contributors who understand the real problems faced by financial institutions in emerging markets and want to build infrastructure that actually helps.

### Ways to Contribute

- **Backend Engineering** — Node.js, TypeScript, API design, SEP implementations
- **Smart Contracts** — Soroban/Rust contract development
- **Mobile Development** — React Native, Android, iOS
- **Frontend Engineering** — Next.js, TailwindCSS, data visualization
- **Compliance and Fintech** — KYC/AML domain knowledge, regulatory research
- **DevOps** — Docker, Kubernetes, CI/CD, cloud infrastructure
- **Security** — threat modeling, audit preparation, penetration testing
- **Technical Writing** — guides, API docs, architecture documentation
- **Testing** — unit tests, integration tests, end to end test scenarios

### Getting Started

1. Read the [Contributing Guide](docs/guides/contributing.md)
2. Browse issues labeled [`good first issue`](https://github.com/anchorflow/anchorflow/issues?q=label%3A%22good+first+issue%22)
3. Read the [Architecture Overview](docs/architecture/overview.md)
4. Set up your local environment using the [Local Development Guide](docs/guides/local-development.md)
5. Join the community on Discord

---

## 🛠️ Tech Stack

| Layer | Technology |
|---|---|
| Core API | Node.js, TypeScript, Fastify, PostgreSQL |
| Operator Dashboard | Next.js, TypeScript, TailwindCSS |
| Mobile App | React Native, TypeScript |
| Smart Contracts | Rust, Soroban SDK |
| Developer SDK | TypeScript |
| Infrastructure | Docker, Kubernetes, GitHub Actions |
| Blockchain | Stellar Network, Horizon API |
| Monorepo | Turborepo |

---

## 🚀 Getting Started

### Prerequisites

- Node.js `>=20.0.0`
- Rust `>=1.74.0`
- Docker and Docker Compose
- A Stellar testnet account

### Local Development

```bash
# clone the repo
git clone https://github.com/anchorflow/anchorflow.git
cd anchorflow

# install dependencies
npm install

# copy environment variables
cp .env.example .env

# start all services
docker-compose up -d

# run database migrations
npm run db:migrate

# start all apps in development mode
npm run dev
```

### Running a Specific App

```bash
# dashboard only
npm run dev --filter=dashboard

# api only
npm run dev --filter=api

# mobile only
npm run dev --filter=mobile
```

### Running Tests

```bash
# all tests
npm run test

# specific package
npm run test --filter=sep-engine

# contracts
cargo test
```

---

## 🌍 Who This Is For

AnchorFlow is built for:

- **Mobile money operators** in Africa and Asia who want to connect their networks to Stellar
- **Credit unions and microfinance banks** who want to offer cross-border payment services to their members
- **Fintechs** building remittance products on Stellar corridors
- **NGOs and development organizations** disbursing aid payments via Stellar
- **Central banks** exploring digital currency infrastructure on Stellar

---

## 🌍 Why Stellar

- **Anchor ecosystem** — Stellar already has an anchor network. AnchorFlow makes it easier to join and extend it
- **SEP standards** — Stellar's SEP framework gives us a clear protocol specification to implement
- **Speed and cost** — 3-5 second settlement and fraction-of-a-cent fees make real-world payment flows viable
- **Mission alignment** — Stellar's focus on financial inclusion is exactly the problem AnchorFlow is solving
- **Soroban** — smart contract support gives us programmable compliance and asset management on-chain

---

## 📖 Documentation

All documentation lives in the `docs/` folder.

Key documents:

- [Architecture Overview](docs/architecture/overview.md)
- [SEP Implementation Guide](docs/guides/sep-implementation.md)
- [Deploying Your First Anchor](docs/guides/deploying-your-first-anchor.md)
- [KYC Provider Integration](docs/guides/kyc-provider-integration.md)
- [Liquidity Management](docs/guides/liquidity-management.md)
- [API Reference](docs/api/api-reference.md)
- [Contributing Guide](docs/guides/contributing.md)

---

## 🔒 Security

AnchorFlow handles real money for real institutions. Security is our highest priority. If you discover a vulnerability please do **not** open a public issue. Send a responsible disclosure to **security@anchorflow.org**. We will respond within 48 hours.

All production deployments should be audited before going live. We will publish audit reports publicly in `docs/audits/` as they are completed.

---

## 📜 License

AnchorFlow is open source software licensed under the [Apache 2.0 License](LICENSE).

---

## 🌱 Community

- **GitHub Discussions** — technical proposals and questions
- **Discord** — [Join our server](#) *(coming soon)*
- **Twitter/X** — [@AnchorFlow](#) *(coming soon)*
- **Telegram** — [t.me/anchorflow](#) *(coming soon)*

---

<div align="center">

**The missing infrastructure layer for the Stellar anchor network.**

Built in public. For institutions that serve the underserved.

⭐ Star us • 🍴 Fork the repo • 🐛 Open an issue • 📖 Improve the docs

</div>
