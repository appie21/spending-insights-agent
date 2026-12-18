# spending-insights-agent

A tool-using spending assistant over a ledger, in pure Kotlin/JVM with no runtime dependencies. The planner is rule-based, so it runs offline and needs no API key; the `Planner` interface is where an LLM could plug in.

## What it does
- Money is stored as `Long` paise; amounts print with Indian digit grouping
- Merchant normalizer and keyword categorizer
- Detectors: recurring payments (with price-change report), anomalies (robust z-score on median/MAD), duplicate charges
- 8 read-only, validated tools. There is no money-moving tool, and the planner refuses transfers and investment advice

## Run
```
.\gradlew.bat test
.\gradlew.bat run "--args=ask What subscriptions do I have?"
.\gradlew.bat run "--args=eval"
```
The first word of `--args` must be a command: `ask` or `eval`.

## Results (seeded synthetic data: 237 transactions, Jul-Dec 2026)
- Categorizer accuracy: 0.899 (known miss: a chai shop)
- Recurring payments found: 6/6 (including one price change)
- Anomalies found: 3/3
- Duplicate charges found: 2/2
- Question routing: 22/22 on the development set, 9/11 on a held-out set

The detector results come from data generated with those cases planted in it, so they show the detectors work, not how they would do on real statements.

## Notes
Personal project; synthetic data only. 16 unit tests.
