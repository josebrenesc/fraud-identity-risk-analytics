# Synthetic Data Generation Notes

The dataset was generated for portfolio use with a fixed random seed.

## Design assumptions

- Transaction dates cover January 2025 through June 2026.
- Fraud probability increases with selected synthetic risk indicators, including
  cross-border activity, untrusted devices, repeated login failures, high-value
  transactions, and high composite risk scores.
- All confirmed fraud transactions trigger an alert in this learning scenario.
- Investigation outcomes contain confirmed fraud, false positives, inconclusive
  cases, and pending cases.
- Raw files intentionally include duplicates, inconsistent country formatting,
  and missing device identifiers so that the cleaning workflow can be demonstrated.

## Important interpretation rule

These assumptions create useful patterns for learning. They are not estimates of
real fraud prevalence, rule performance, customer behavior, or operational outcomes.
