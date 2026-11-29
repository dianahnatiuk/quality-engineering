---
owner: dianahnatiuk
status: published
review_date: 2027-02-20
tags: [architecture]
---

# Матриця покриття аудиторій (ЛР№10, Завдання 2)

Дата: 2026-11-22. Власник: dianahnatiuk. Паспорт: [README](https://github.com/dianahnatiuk/quality-engineering/blob/main/README.md), [SDD](sdd.md), [ISD](isd.md), [ADR](adr/0001-java-jdk-http-stack.md).

| Аудиторія | Ключові питання | Документ-відповідь | Статус |
|---|---|---|---|
| Новачок | Як запустити проєкт локально? | `README.md` → «Швидкий старт» | було прогалиною (старий README описував лише ЛР№3, теги без `lab3-`) → **закрито** новим README |
| Новачок | Де документація і з чого почати? | `README.md` → «Документація» | **закрито** |
| Розробник | З якими компонентами взаємодіє мій модуль? | `docs/architecture/sdd.md` §1–2 (C4, таблиця залежностей) | покрито |
| Розробник | Чому прийнято саме такі рішення? | `docs/architecture/adr/0001`, `0002` | покрито |
| Розробник | Яка модель даних? | `docs/architecture/sdd.md` §3 | покрито (поля records lab8 — за кодом) |
| QA | Де описані контракти поведінки? | `docs/architecture/sdd.md` §4, `requests.http` | покрито |
| QA | Як відтворити збій залежності? | `docs/architecture/sdd.md` §4 (`POST :9001/control`: `delay`, `error500`) | покрито |
| QA | Які тести є і як їх запустити? | `docs/developer/testing.md`, `README.md` → «Команди» | було прогалиною (переліку тестів не було) → **закрито** `docs/developer/testing.md` |
| DevOps | Як розгорнути і відкотити реліз? | `docs/architecture/isd.md` §2 (порядок підняття, відкат за тегом) | покрито |
| DevOps | Які стадії CI і Quality Gates? | `docs/architecture/isd.md` §5 | покрито |
| DevOps | Які RTO/RPO? | `docs/architecture/isd.md` §6 | покрито |
| Бізнес | Що система робить і для кого? | `README.md` (перший абзац) | **закрито** |
| Бізнес | Яка вартість технічного боргу? | `LAB9-README.md`, `docs/lab9/FINANCIAL_LEDGER.md` (знімок на дату запуску) | покрито (знімок) |

Висновок: закрито 4 прогалини (новачок ×2, бізнес, QA); відкритих немає.

## Див. також

- [SDD](sdd.md)
- [ISD](isd.md)
- [Тести](../developer/testing.md)
- [Регламент підтримки](../developer/maintenance.md)
