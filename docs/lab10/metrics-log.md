# Metrics log (Lab10, Task 1)

Generated: 2026-11-22T00:08:37; branch: lab10; HEAD: c7877c8

## Commands
- Last Updated Age: `git log -1 --format=%cs -- <file>`
- Doc commits: `git log --oneline -- <file>`
- Code commits since last doc update: `git log --oneline <hash>..HEAD -- src tools`
- Access Evidence (proxy): `git grep -l -F <file name>` (inbound references from other tracked files)
- Per module: `git log --oneline -- src/main/java/<lab>` and `docs/<lab>`; authors: `git shortlog -sn HEAD -- <path>`

## Per-document
| File | Last commit | Age (days) | Doc commits | Code commits since last doc commit | Inbound refs |
|---|---|---|---|---|---|
| .env.example | 2026-11-02 | 20 | 1 | 15 | 6 |
| .github/workflows/hotspots.yml | 2026-11-09 | 13 | 1 | 2 | 2 |
| .gitignore | 2026-11-02 | 20 | 1 | 15 | 7 |
| .gitleaks.toml | 2026-11-02 | 20 | 1 | 15 | 5 |
| LAB8-README.md | 2026-11-08 | 14 | 1 | 9 | 1 |
| LAB9-README.md | 2026-11-21 | 1 | 1 | 0 | 2 |
| README.md | 2026-11-02 | 20 | 1 | 15 | 5 |
| docs/DEMO.md | 2026-11-02 | 20 | 1 | 15 | 3 |
| docs/REPORT.md | 2026-11-02 | 20 | 1 | 15 | 5 |
| docs/lab5/reliability-results.md | 2026-11-02 | 20 | 1 | 15 | 3 |
| docs/lab5/stability-results.md | 2026-11-02 | 20 | 1 | 15 | 3 |
| docs/lab7/REPORT.md | 2026-11-09 | 13 | 1 | 2 | 5 |
| docs/lab7/hotspots.md | 2026-11-09 | 13 | 1 | 2 | 3 |
| docs/lab8/REPORT.md | 2026-11-08 | 14 | 1 | 9 | 5 |
| docs/lab9/FINANCIAL_LEDGER.md | 2026-11-21 | 1 | 1 | 0 | 4 |
| docs/lab9/Report.md | 2026-11-21 | 1 | 1 | 0 | 1 |
| docs/sca/TRIAGE.md | 2026-11-02 | 20 | 1 | 15 | 5 |
| pom.xml | 2026-11-02 | 20 | 1 | 15 | 11 |
| requests.http | 2026-11-02 | 20 | 1 | 15 | 3 |
| scripts/hooks/pre-commit | 2026-11-02 | 20 | 1 | 15 | 10 |

## Per-module
| Module | Code commits | Doc commits (docs/<lab>) | Authors |
|---|---|---|---|
| lab2 | 6 | 0 | 1 |
| lab4 | 1 | 0 | 1 |
| lab8 | 6 | 8 | 1 |
| lab9 | 1 | 1 | 1 |

Tracked generated files under build/ and target/: 20
