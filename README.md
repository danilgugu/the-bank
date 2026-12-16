# the-bank-docs

Architecture docs, ADRs, diagrams and runbooks for **The Bank**, a portfolio project: a mock bank with no real money that tackles real fintech problems (concurrency, idempotency, double-entry accounting, distributed transactions).

## Architecture decision records
| ADR | Title |
|---|---|
| [0001](adr/0001-record-architecture-decisions.md) | Record architecture decisions |
| [0002](adr/0002-polyrepo-with-gitops.md) | Polyrepo with a dedicated GitOps repository |
| [0003](adr/0003-k3s-on-single-ec2.md) | k3s on a single EC2 ARM instance |
| [0004](adr/0004-multi-currency-double-entry-ledger.md) | Multi-currency double-entry ledger |
| [0005](adr/0005-money-as-integer-minor-units.md) | Money as integer minor units |

## Repositories
| Repo | Purpose |
|---|---|
| the-bank-contracts | Protobuf/OpenAPI contracts, generated clients |
| the-bank-go-kit | Shared Go library |
| the-bank-identity-service | Users, auth, JWT |
| the-bank-ledger-service | Accounts, double-entry journal, holds |
| the-bank-transfers-service | Transfer state machine, idempotency, sagas |
| the-bank-fx-service | Currency registry, rates, quotes |
| the-bank-gateway-service | Public REST API |
| the-bank-web | Web client |
| the-bank-ci | Reusable CI workflows |
| the-bank-gitops | Argo CD apps and Helm values |
| the-bank-infra | Terraform for AWS |
| the-bank-dev-env | Local Docker Compose environment |
