# Contributing to AnchorFlow

Thank you for your interest in contributing! AnchorFlow is an open-source project and we welcome contributions of all kinds.

## Getting Started

1. **Fork** the repository and clone your fork.
2. Create a new branch: `git checkout -b feat/your-feature-name`
3. Install dependencies: `pnpm install`
4. Make your changes with tests.
5. Push and open a **Pull Request** against `main`.

## Development Setup

```bash
# Install all workspace dependencies
pnpm install

# Build all packages
pnpm turbo build

# Run tests
pnpm turbo test

# Lint & format
pnpm turbo lint
pnpm turbo format
```

## Branch Naming Conventions

| Prefix      | Purpose                          |
|-------------|----------------------------------|
| `feat/`     | New feature                      |
| `fix/`      | Bug fix                          |
| `docs/`     | Documentation only               |
| `refactor/` | Code refactoring, no feature/fix |
| `chore/`    | Tooling, CI, dependencies        |

## Pull Request Guidelines

- Keep PRs focused — one concern per PR.
- All CI checks must pass before review.
- Reference the relevant GitHub issue with `Closes #<issue>`.
- Add or update tests for any changed behaviour.
- Update documentation in `docs/` if needed.

## Code Style

- **TypeScript**: ESLint + Prettier (config at root).
- **Rust**: `rustfmt` + `clippy` (run `cargo fmt && cargo clippy`).
- Commit messages follow [Conventional Commits](https://www.conventionalcommits.org/).

## Reporting Issues

Use the [GitHub Issue Templates](.github/ISSUE_TEMPLATE/) to report bugs or request features. Please search existing issues before opening a new one.

## Security

Do **not** open a public GitHub issue for security vulnerabilities. Instead, email **security@anchorflow.io** with details.

## License

By contributing, you agree that your contributions will be licensed under the [Apache 2.0 License](./LICENSE).
