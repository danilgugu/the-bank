# ADR-0002: Polyrepo with a dedicated GitOps repository

- Status: accepted, amended by ADR-0006
- Date: 2026-11-26

## Context
The system consists of several independently deployable Go services, a web client, shared contracts and infrastructure code.

## Decision
- One repository per deployable or shared unit, all prefixed `the-bank-`. Services use the `-service` suffix.
- `the-bank-contracts` holds protobuf/OpenAPI definitions and publishes versioned generated clients (Go module tags, npm package).
- `the-bank-go-kit` holds shared Go code and is versioned with semver tags.
- `the-bank-ci` holds reusable GitHub Actions workflows (`workflow_call`), referenced by tag (`@v1`).
- `the-bank-gitops` holds the desired cluster state. Service CI never deploys directly. It opens a PR that bumps the image tag, and Argo CD syncs the change.
- `the-bank-infra` holds Terraform for cloud resources.
- Local cross-repo development uses a `go.work` file in the (non-repo) parent folder. Service `go.mod` files must never contain committed `replace` directives. CI always resolves tagged versions.

## Alternatives considered
- **Monorepo:** atomic cross-cutting changes and simpler CI, but less representative of multi-team setups and it blurs service ownership.

## Consequences
- Cross-repo changes require ordered releases: contracts first, then go-kit, then services. Renovate automates the version bumps.
- An end-to-end test suite in `the-bank-dev-env` is needed to verify compatibility of pinned versions.
- Deployments are auditable through git history in `the-bank-gitops`.
