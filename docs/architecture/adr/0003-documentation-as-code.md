---
owner: dianahnatiuk
status: published
review_date: 2027-05-21
adr_status: accepted
tags: [architecture, ops]
---

# ADR-0003: Documentation as Code (MkDocs Material + GitHub Pages)

- **Статус:** accepted
- **Дата:** 2026-11-27
- **Власник:** dianahnatiuk

## Контекст

Документація паспорта (SDD, ISD, ADR) лежала файлами в `docs/lab10/` без навігації, перевірок
посилань і контролю актуальності. Потрібен єдиний сайт, який збирається автоматично та
відхиляє дефектну документацію так само, як CI відхиляє зламаний код.

## Розглянуті альтернативи

1. Notion / Confluence: зручно, але немає версіонування разом із кодом і CI-перевірок.
2. Лише Markdown у репозиторії: версіонування є, навігації та перевірки посилань немає.
3. **MkDocs Material + GitHub Actions + GitHub Pages**: документація як код, `--strict`, безкоштовний хостинг.

## Рішення

Варіант 3. Чотирирівнева піраміда (README, `docs/developer`, `docs/api`, `docs/architecture`),
front matter-паспорти (owner, status, review_date), `CODEOWNERS`, збірка `mkdocs build --strict`
у конвеєрі, публікація на GitHub Pages лише з гілки `main`.

## Наслідки

- (+) Мертві посилання й сторінки поза навігацією зупиняють збірку; дата редагування береться з Git.
- (+) Актуальність контролюється скриптом за `review_date`.
- (−) Автор PR не може сам схвалити зміну (CODEOWNERS), тож повний ефект потребує другого рев'юера.
- (−) Залежність від плагінів MkDocs; зміну інструмента оформити новим ADR (цей стане superseded).

## Див. також

- [ADR-0004](0004-api-first-openapi.md)
- [ISD §5: CI/CD](../isd.md)
- [Регламент підтримки](../../developer/maintenance.md)
- [CONTRIBUTING](../../developer/CONTRIBUTING.md)
