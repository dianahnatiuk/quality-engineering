# Metrics log (Lab10, Task 1)

Generated: 2026-11-23T08:40:24; branch: lab10; HEAD: de7d986

## Commands
- Last Updated Age: `git log -1 --format=%cs -- <file>`
- Doc commits: `git log --oneline -- <file>`
- Code commits since last doc update: `git log --oneline <hash>..HEAD -- src tools`
- Access Evidence (proxy): `git grep -l -F <file name>` (inbound references from other tracked files)
- Per module: `git log --oneline -- src/main/java/<lab>` and `docs/<lab>`; authors: `git shortlog -sn HEAD -- <path>`

## Per-document
| File | Last commit | Age (days) | Doc commits | Code commits since last doc commit | Inbound refs |
|---|---|---|---|---|---|
| .env.example | 2026-11-02 | 21 | 1 | 16 | 8 |
| .github/workflows/hotspots.yml | 2026-11-09 | 14 | 1 | 3 | 5 |
| .gitignore | 2026-11-22 | 1 | 2 | 1 | 8 |
| .gitleaks.toml | 2026-11-02 | 21 | 1 | 16 | 5 |
| LAB8-README.md | 2026-11-22 | 1 | 3 | 1 | 3 |
| LAB9-README.md | 2026-11-22 | 1 | 2 | 1 | 5 |
| README.md | 2026-11-23 | 0 | 3 | 0 | 8 |
| docs/DEMO.md | 2026-11-22 | 1 | 2 | 1 | 4 |
| docs/REPORT.md | 2026-11-22 | 1 | 3 | 1 | 5 |
| docs/architecture/adr/0001-java-jdk-http-stack.md | 2026-11-22 | 1 | 1 | 1 | 1 |
| docs/architecture/adr/0002-retry-fallback-value-objects.md | 2026-11-22 | 1 | 1 | 1 | 1 |
| docs/handover.md | 2026-11-22 | 1 | 1 | 1 | 1 |
| docs/isd.md | 2026-11-23 | 0 | 2 | 0 | 4 |
| docs/lab10/audience-matrix.md | 2026-11-22 | 1 | 1 | 1 | 0 |
| docs/lab10/metrics-log.md | 2026-11-22 | 1 | 1 | 1 | 2 |
| docs/lab10/task1-audit.md | 2026-11-22 | 1 | 2 | 1 | 8 |
| docs/lab5/reliability-results.md | 2026-11-22 | 1 | 3 | 1 | 5 |
| docs/lab5/stability-results.md | 2026-11-22 | 1 | 3 | 1 | 4 |
| docs/lab7/REPORT.md | 2026-11-22 | 1 | 3 | 1 | 5 |
| docs/lab7/hotspots.md | 2026-11-09 | 14 | 1 | 3 | 5 |
| docs/lab8/REPORT.md | 2026-11-22 | 1 | 3 | 1 | 5 |
| docs/lab9/FINANCIAL_LEDGER.md | 2026-11-22 | 1 | 3 | 1 | 6 |
| docs/lab9/Report.md | 2026-11-22 | 1 | 3 | 1 | 3 |
| docs/maintenance.md | 2026-11-23 | 0 | 2 | 0 | 1 |
| docs/sca/TRIAGE.md | 2026-11-02 | 21 | 1 | 16 | 5 |
| docs/sdd.md | 2026-11-23 | 0 | 2 | 0 | 5 |
| docs/testing.md | 2026-11-22 | 1 | 1 | 1 | 2 |
| pom.xml | 2026-11-02 | 21 | 1 | 16 | 11 |
| requests.http | 2026-11-23 | 0 | 2 | 0 | 8 |
| scripts/hooks/pre-commit | 2026-11-02 | 21 | 1 | 16 | 10 |

## Per-module
| Module | Code commits | Doc commits (docs/<lab>) | Authors |
|---|---|---|---|
| lab2 | 7 | 0 | 1 |
| lab4 | 1 | 0 | 1 |
| lab8 | 6 | 11 | 1 |
| lab9 | 1 | 3 | 1 |

Tracked generated files under build/ and target/: 0
