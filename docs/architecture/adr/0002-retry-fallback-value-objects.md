---
owner: dianahnatiuk
status: published
review_date: 2027-05-21
adr_status: accepted
tags: [architecture]
---

# ADR-0002: Retry з backoff + Fallback на незмінних Value Objects

- **Статус:** accepted
- **Дата:** 2026-11-07 (за історією Git: коміт `864ab69`; задокументовано 2026-11-22)
- **Власник:** dianahnatiuk

## Контекст
Виклик Pricing Service може бути повільним або повертати 5xx. Без захисту `MainService` віддає помилку 500. Цикл із мутабельним лічильником мав високу Chapin-складність (ЛР№7).

## Розглянуті альтернативи
1. Без захисту (baseline) — простота, але збій залежності = збій користувача.
2. Circuit Breaker (Resilience4j) — потужніше, але нова залежність.
3. **Власні Retry(3, backoff) + Fallback ціни**, стан у незмінних `RetryPolicy` / `RetryContext` (рекурсія замість циклу).

## Рішення
Варіант 3. Стратегія обирається Lookup Table (`Map<Boolean, Function>`), прапорець перемикається `POST /control {"resilience":...}`. При вичерпанні спроб — `degraded:fallback` з `cfg.fallbackPrice` і кодом 200.

## Наслідки
- (+) Менша складність, тестованість (`Sleeper` підміняється), немає нових залежностей.
- (−) Fallback маскує збій: клієнт отримує 200 — потрібно дивитися на `degraded`.
- (−) Немає circuit breaker: при тривалій відмові кожен запит повторює всі спроби. Тоді — новий ADR (цей стане superseded).

## Див. також

- [SDD](../sdd.md)
- [ADR-0001](0001-java-jdk-http-stack.md)
- [Тести (RetryValueObjectsTest)](../../developer/testing.md)
