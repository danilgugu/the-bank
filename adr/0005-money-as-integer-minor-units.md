# ADR-0005: Money as integer minor units

- Status: accepted
- Date: 2026-11-26

## Context
Floating-point arithmetic cannot represent most decimal fractions exactly, which leads to drift in balances.

## Decision
- **Amounts:** stored and transmitted as `int64` minor units (for example cents), always paired with a currency code. The minor-unit exponent comes from the currency registry: USD is 2, JPY is 0.
- **FX rates:** represented as arbitrary-precision decimals (`cockroachdb/apd`), never floats.
- **Rounding:** conversion results are rounded toward zero in the bank's favor, and the rounding rule is recorded with the entry.
- **APIs:** amounts are exposed as `{ "amount": "1234", "currency": "USD" }`, with the integer encoded as a string so JavaScript clients don't lose precision.

## Consequences
- The UI must format amounts using the currency exponent.
- The maximum representable amount is about 9.2e16 minor units, which is ample.
