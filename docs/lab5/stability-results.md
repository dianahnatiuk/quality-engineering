> **DEPRECATED (2026-11-22):** archived record, not maintained. See docs/lab10/task1-audit.md.

| Сценарій | --cpus | --memory | шум | p95, мс (медіана) | p95 мін–макс | Error Rate % (медіана) | RPS (медіана) | RAM пік, МБ | FAIL з N |
|---|---|---|---|---|---|---|---|---|---|
| A_isolated | 2 | 1g | 0 | 546.6 | 514–839 | 0.0 | 242.0 | 283.0 | 3 з 3 |
| B_cpu_limited | 0.5 | 1g | 0 | 3000.5 | 3000–3001 | 11.7 | 46.6 | 237.0 | 3 з 3 |
| C_noisy_neighbor | 1 | 1g | 4 | 3101.4 | 3101–5500 | 83.7 | 28.4 | 228.0 | 3 з 3 |
