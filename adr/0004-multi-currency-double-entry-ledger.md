# ADR-0004: Multi-currency double-entry ledger

- Status: accepted
- Date: 2026-11-26

## Context
The MVP supports only USD. Later we want instant currency conversion, imaginary currencies with service-defined rates, and user-created currencies. Retrofitting currency into a single-currency ledger is painful.

## Decision
- **Double-entry:** every journal entry consists of postings whose amounts sum to zero, **per currency**. The invariant `SUM(balances) == 0` holds for each currency at all times.
- **Currencies are data, not code:** a `currencies` registry table (code, name, symbol, exponent, rate provider, issuer). The MVP seeds only `USD`.
- **Accounts are per currency:** a User has at most one Account per Currency. In the MVP every User has exactly one USD Account.
- **Money creation:** money is created only by posting from a `system:mint:<CCY>` account, for example the signup bonus.
- **Conversions:** a posting never crosses currencies. A conversion is two balanced legs through FX pool accounts (`user:A -> fx-pool:A`, `fx-pool:B -> user:B`). The applied rate and the quote ID are stored on the entry.
- **Immutability:** postings are never updated or deleted. Corrections are reversal entries.
- **Concurrency:** balance changes lock the involved accounts with `SELECT ... FOR UPDATE` in deterministic order (ascending ID) to prevent deadlocks.

## Consequences
- The schema is slightly more complex than needed for the MVP.
- FX and custom currencies require no ledger migration.
- Invariants are cheap to verify in tests and in a periodic reconciliation job.
