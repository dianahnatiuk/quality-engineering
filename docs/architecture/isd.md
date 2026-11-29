---
owner: dianahnatiuk
status: published
review_date: 2027-02-20
tags: [architecture, ops]
---

# ISD — Infrastructure Specification Document

**Власник:** dianahnatiuk. **Статус:** актуальний на 2026-11-22. Компоненти: [sdd.md](sdd.md).

## 1. Топологія розгортання
Локальна (JVM-процеси на одній машині) + хмарний CI (GitHub Actions у Docker-контейнері). Контейнерного/хмарного runtime для сервісів немає.

## 2. Середовища

| Середовище | Де | Що запущено |
|---|---|---|
| dev | ноутбук розробника, IntelliJ IDEA, JDK 21+ | `ExternalService` (:9001), `MainService` (:9000), `LoadTest`, `FinancialSimulator` |
| test | `mvn test` (JUnit 5) локально та в CI | тести піднімають сервіси на 9000/9001 — зупиніть їх у IDE перед запуском |
| production | відсутнє (навчальний проєкт) | — |

Порядок підняття: 1) `ExternalService` :9001, 2) `MainService` :9000 (залежить від :9001), 3) клієнти. Перевірка готовності після старту: `GET :9000/api/health` має повернути 200 (`pricing: UP`); 503 означає, що `ExternalService` не піднято. Відкат: `git checkout <тег>` (теги `lab2-final`, `lab3-*`) і перезапуск у тому ж порядку.

## 3. Змінні середовища (без секретів)

| Змінна | Компонент | Призначення |
|---|---|---|
| `PRICING_API_KEY` | `MainService` | ключ Pricing Service (шаблон `.env.example`, `.env` в `.gitignore`) |
| `SONAR_PROJECT_KEY` | `fetch-report` | ключ проєкту SonarCloud |
| `HOURLY_RATE` (40), `OVERLOAD_COEFF` (1.3), `DISCOUNT_RATE` (0.01) | `FinancialSimulator` | параметри моделі |
| `CHURN_SINCE`, `OUT_DIR` | CI | вікно churn (90 днів), каталог звіту |

## 4. Сховища даних
БД немає. Стан: Git-репозиторій `dianahnatiuk/quality-engineering`, `docs/**` (знімки метрик). Імітація БД — семафор `DB_POOL_SIZE=4` в `ExternalService`.

## 5. CI/CD (`.github/workflows/hotspots.yml`)

| Параметр | Значення |
|---|---|
| Тригери | `push`, `pull_request` |
| Середовище | `ubuntu-latest`, контейнер `eclipse-temurin:21-jdk` |
| Стадії | install git → checkout (`fetch-depth: 0`) → safe.directory → компіляція `ComplexityMeter`+`HotspotMatrix` → complexity CSV → churn з `git log` → Hotspots matrix → upload artifact |
| Quality Gates | у CI немає; локально `ComplexityMeter --fail-over` (Cognitive>15 або Cyclomatic>10 → код 1) та pre-commit hook Gitleaks |

## 6. Моніторинг і резервне копіювання

| Аспект | Рішення |
|---|---|
| Моніторинг | логи Log4j 2; поля `attempts`, `degraded` у відповіді API; звіт hotspots як CI-артефакт; readiness `GET :9000/api/health` (200 UP / 503 DEGRADED) |
| Резервне копіювання | `git push` у GitHub (remote `origin`) |
| **RPO** | 0 — персистентних даних немає; втрата обмежена незапушеними комітами |
| **RTO** | ≤ 30 хв: `git clone` + `mvn test` + запуск двох сервісів |

## Див. також

- [SDD](sdd.md)
- [ADR-0001](adr/0001-java-jdk-http-stack.md)
- [ADR-0003](adr/0003-documentation-as-code.md)
- [Регламент підтримки](../developer/maintenance.md)
- [Handover](../developer/handover.md)
