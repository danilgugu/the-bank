# The Bank

A social network built around play money. You send friends money that isn't real, with a note, as a way to say hi and joke around. Even one cent starts a conversation.

Underneath it is a real bank: double-entry bookkeeping, exactly-once transfers, and books that always balance under concurrent load.

> A portfolio project. No real money is involved.

## Status

The ledger core works and is tested against real Postgres. It is not exposed over an API yet, and the other services are scaffolds.

## Architecture

The target design:

```mermaid
flowchart LR
    web[Web client] --> gateway[Gateway<br/>public REST API]
    gateway --> identity[Identity<br/>users, auth]
    gateway --> transfers[Transfers<br/>transfer lifecycle]
    gateway --> ledger[Ledger<br/>accounts, entries]
    gateway --> fx[FX<br/>currencies, rates]
    transfers --> ledger
    identity --> identitydb[(identity)]
    transfers --> transfersdb[(transfers)]
    ledger --> ledgerdb[(ledger)]
    fx --> fxdb[(fx)]
```

- The ledger is the source of truth for money. Each movement is an immutable Entry whose Postings sum to zero.
- Each service owns its own Postgres database.
- Terms such as Entry, Posting and Overdraft Limit are defined in the [glossary](GLOSSARY.md).

## Repositories

| Repository | Purpose | Status |
|---|---|---|
| [the-bank-ledger-service](https://github.com/danilgugu/the-bank-ledger-service) | Accounts and the double-entry journal | Core built [![ci](https://github.com/danilgugu/the-bank-ledger-service/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/danilgugu/the-bank-ledger-service/actions/workflows/ci.yml) |
| [the-bank-transfers-service](https://github.com/danilgugu/the-bank-transfers-service) | Transfer lifecycle, idempotency, sagas | Scaffold |
| [the-bank-identity-service](https://github.com/danilgugu/the-bank-identity-service) | Users, authentication, JWT | Scaffold |
| [the-bank-fx-service](https://github.com/danilgugu/the-bank-fx-service) | Currency registry, rates, quotes | Scaffold |
| [the-bank-gateway-service](https://github.com/danilgugu/the-bank-gateway-service) | Public REST API | Scaffold |
| [the-bank-web](https://github.com/danilgugu/the-bank-web) | Web client | Scaffold |
| [the-bank-contracts](https://github.com/danilgugu/the-bank-contracts) | Protobuf/OpenAPI contracts, generated clients | Scaffold |
| [the-bank-go-kit](https://github.com/danilgugu/the-bank-go-kit) | Shared Go library | Money type built [![ci](https://github.com/danilgugu/the-bank-go-kit/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/danilgugu/the-bank-go-kit/actions/workflows/ci.yml) |
| [the-bank-ci](https://github.com/danilgugu/the-bank-ci) | Reusable CI workflows | In use |
| [the-bank-dev-env](https://github.com/danilgugu/the-bank-dev-env) | Local Postgres and NATS in Docker Compose | In use |
| [the-bank-gitops](https://github.com/danilgugu/the-bank-gitops) | Argo CD apps and Helm values | Scaffold |
| [the-bank-infra](https://github.com/danilgugu/the-bank-infra) | Terraform for AWS | Scaffold |

## Quick start

You need Git, Go and Docker. On Windows, run this in Git Bash.

```bash
git clone https://github.com/danilgugu/the-bank.git
cd the-bank
./bootstrap.sh
cd the-bank-ledger-service
go test ./...
```

`bootstrap.sh` clones the other repositories into this folder and creates a `go.work` that links the Go modules locally. Local infrastructure is described in [the-bank-dev-env](https://github.com/danilgugu/the-bank-dev-env).

## Architecture decision records

| ADR | Title |
|---|---|
| [0001](adr/0001-record-architecture-decisions.md) | Record architecture decisions |
| [0002](adr/0002-polyrepo-with-gitops.md) | Polyrepo with a dedicated GitOps repository |
| [0003](adr/0003-k3s-on-single-ec2.md) | k3s on a single EC2 ARM instance |
| [0004](adr/0004-multi-currency-double-entry-ledger.md) | Multi-currency double-entry ledger |
| [0005](adr/0005-money-as-integer-minor-units.md) | Money as integer minor units |
| [0006](adr/0006-umbrella-repository.md) | Umbrella repository as the entry point |
