---
owner: dianahnatiuk
status: published
review_date: 2027-02-20
tags: [ops]
---

# Внесок у проєкт

## Локальне середовище

1. JDK 21+, Maven, IntelliJ IDEA. Скопіюйте `.env.example` у `.env` і задайте `PRICING_API_KEY`.
2. Тести: `mvn test` (зупиніть `ExternalService`/`MainService` в IDE перед запуском).
3. Запуск: спершу `lab2.service.ExternalService` (:9001), потім `lab2.service.MainService` (:9000);
   перевірка готовності: `GET http://127.0.0.1:9000/api/health` має повернути 200.
4. Документація: `pip install -r requirements.txt`, далі `mkdocs serve` (сайт на `http://127.0.0.1:8000`).
5. Лінтери: `npx markdownlint-cli2` та `npx @stoplight/spectral-cli lint docs/api/openapi.yaml`.

## Стандарти коду

- Складність методів: Cognitive ≤ 15, Cyclomatic ≤ 10 (`ComplexityMeter --fail-over`).
- Секрети лише зі змінних середовища; pre-commit hook Gitleaks (`scripts/hooks/pre-commit`).
- Стандарти з ЛР№1: ЗАМІНІТЬ цей рядок власним переліком правил.

## Коміти

Формат `тип(область): опис`, наприклад `docs(api): describe GET /api/health`.
Для документації: `docs(...)`; для краш-тесту CI: `docs(ci): ... FAIL` / `docs(ci): ... PASS`.

## Definition of Done: docs-or-don't-merge

Pull request, що змінює публічну поведінку (новий ендпоінт, зміна конфігурації, формат відповіді),
не зливається, поки не виконано всі пункти:

- [ ] Оновлено `docs/` (SDD/ISD/ADR зачеплених компонентів)
- [ ] Оновлено `docs/api/openapi.yaml`
- [ ] Додано запис у `CHANGELOG.md`
- [ ] `spectral lint`, markdownlint і `mkdocs build --strict` проходять
- [ ] Оновлено `review_date` у front matter змінених документів

## Життєвий цикл документа

- Статуси: `draft` → `in-review` → `published` → `deprecated`.
- Застарілі сторінки не видаляються: `status: deprecated`, поле `replaced_by` і банер із посиланням
  на актуальний документ (приклад: [старий README](legacy-readme-lab3.md)).
- ADR не переписуються: нове рішення = новий запис, старий отримує статус `superseded`.
- Мажорні зміни документації фіксуються тегами `docs-v1.0`, `docs-v2.0`; знімок відновлюється
  командою `git checkout docs-v1.0`.
- Щоденний аудит: `java tools/ReviewDateAudit.java docs` виводить сторінки з простроченим `review_date`.

## Див. також

- [Регламент підтримки](maintenance.md)
- [Тести](testing.md)
- [API-довідка](../api/index.md)
- [SDD](../architecture/sdd.md)
- [ADR-0003](../architecture/adr/0003-documentation-as-code.md)
