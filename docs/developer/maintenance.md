---
owner: dianahnatiuk
status: published
review_date: 2027-02-20
tags: [ops]
---

# Регламент підтримки документації

**Правило:** зміна коду = зміна документації. Жодне злиття в основну гілку без оновлення зачеплених документів.
Цикли: експлуатаційна — 90 днів, архітектурна — 180 днів (пороги Завдання 1).

| Документ | Власник | Цикл перегляду | Дата останнього перегляду | Наступний перегляд |
|---|---|---|---|---|
| `README.md` | dianahnatiuk | 90 днів | 2026-11-22 | 2027-02-20 |
| `docs/architecture/isd.md` | dianahnatiuk | 90 днів | 2026-11-22 | 2027-02-20 |
| `docs/architecture/sdd.md` | dianahnatiuk | 180 днів | 2026-11-22 | 2027-05-21 |
| `docs/architecture/adr/*` | dianahnatiuk | 180 днів (ADR не переписуються; застарілі → superseded) | 2026-11-22 | 2027-05-21 |
| `docs/developer/maintenance.md` | dianahnatiuk | 90 днів | 2026-11-22 | 2027-02-20 |

## Журнал переглядів
- 2026-11-22: регламент створено.
- 2026-11-22: після краш-тесту (новий GET /api/health) оновлено README, SDD, ISD; дата перегляду підтверджена.

## Див. також

- [ISD](../architecture/isd.md)
- [Handover](handover.md)
- [CONTRIBUTING (docs-or-don't-merge)](CONTRIBUTING.md)
- [Тести](testing.md)
