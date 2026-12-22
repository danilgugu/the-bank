# ADR-0006: Umbrella repository as the entry point

- Status: accepted
- Date: 2026-12-22
- Amends: ADR-0001 (location of ADRs), ADR-0002 (the parent folder)

## Context
The system is split across many repositories, so a visitor has no obvious place to start and nothing single to star or share. ADR-0002 also keeps the parent folder outside version control, so the setup script lives in `the-bank-dev-env` and has to reach outside its own repository.

## Decision
- `the-bank-docs` is renamed to `the-bank` and becomes the entry point: product pitch, architecture, ADRs, glossary and the list of repositories.
- A checkout of `the-bank` is the parent folder. The other repositories are cloned inside it, and its `.gitignore` excludes them.
- `bootstrap.sh` moves here from `the-bank-dev-env`. It clones the other repositories and creates `go.work`, which is still never committed.
- ADRs live in `the-bank/adr`.
- The rest of ADR-0002 stands: one repository per unit, versioned by tags.

## Alternatives considered
- **Git submodules:** every commit in a child needs a second commit here to move its pointer, which duplicates the tag-based versioning of ADR-0002.
- **A separate umbrella repository next to `the-bank-docs`:** two repositories that both explain the system.
- **Monorepo:** already rejected in ADR-0002.

## Consequences
- One clone and one script set up the whole workspace.
- The umbrella does not record which child versions work together. Pinned versions and end-to-end tests cover that.
- A new repository must follow the `the-bank-` prefix, or the parent will not ignore it, and must be added to `bootstrap.sh` and the README.
