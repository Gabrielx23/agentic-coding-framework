# Example: 6-week before/after ACF metrics

Illustrative progression of a 6-engineer brownfield service (`billing-service`, TypeScript + PostgreSQL) adopting ACF v0.2.0 incrementally. Not installed into consumer repos by `install.sh`.

## Weekly `acf-project/metrics.md` progression

| Week | Phase | Job type | PRs merged | First-pass approval rate | Avg rework cycles | Review escape rate | Median cycle time (h) | Avg tokens / PR | Avg cost (USD) | Budget breaches | Autonomy level |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 2026-W41 | Baseline (no ACF, ad-hoc prompts) | build | 11 | 27% | 2.6 | 18% | 19.5 | 142000 | 3.40 | - | 1 |
| 2026-W42 | Baseline (no ACF) | build | 12 | 33% | 2.3 | 17% | 18.0 | 136000 | 3.25 | - | 1 |
| 2026-W43 | ACF Core + `probe` + `blind-review` | build-from-spec | 10 | 60% | 1.1 | 0% | 9.5 | 88000 | 1.95 | 1 | 1 |
| 2026-W44 | ACF Core + micro-tickets | build-from-spec | 14 | 71% | 0.8 | 0% | 6.5 | 74000 | 1.65 | 0 | 1 |
| 2026-W45 | + `check-c2-drift.sh` + `session-sync` | build-from-spec | 15 | 80% | 0.5 | 0% | 5.2 | 66000 | 1.45 | 0 | 2 |
| 2026-W46 | Steady state (Core + CI metrics) | build-from-spec | 16 | 81% | 0.4 | 0% | 4.8 | 62000 | 1.38 | 0 | 2 |

## What drove the change
1. **Weeks 41 → 43 (biggest jump):** Running `probe` on `Invoice` / `Refund` eliminated invented business rules; cross-model `blind-review` caught edge cases before human review, dropping review escapes from ~18% to 0%.
2. **Week 44 (lower friction):** Adding 3-line micro-tickets for small bugfixes raised throughput from 10 → 14 PRs/week without bypassing guardrails.
3. **Weeks 45–46 (lower cost & autonomy level 2):** Slimmer `AGENTS.md` + `kb/INDEX.md` cut context tokens by ~55% per PR; automated `check-c2-drift.sh` and zero escapes justified raising `build-from-spec` from autonomy level 1 → 2.

© 2026 Gabriel Slawski · [CC BY 4.0](../LICENSE)
