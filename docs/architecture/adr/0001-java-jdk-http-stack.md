---
owner: dianahnatiuk
status: published
review_date: 2027-05-21
adr_status: accepted
tags: [architecture]
---

# ADR-0001: Стек Java 21 + вбудований JDK HTTP (без фреймворка)

- **Статус:** accepted
- **Дата:** 2026-11-22 (задокументовано заднім числом: рішення прийнято у ЛР№2, коміт `Lab 2: resilience, load test, fault injection`)
- **Власник:** dianahnatiuk

## Контекст
Потрібен мінімальний сервіс із зовнішньою залежністю для вимірювання Performance та Reliability (ISO 25010) і подальшого аудиту коду. Обмеження: навчальний проєкт, один розробник, прозора поведінка потоків.

## Розглянуті альтернативи
1. Spring Boot — зручно, але приховує пул потоків і тайм-аути, велика поверхня залежностей (ризик SCA).
2. Quarkus / Micronaut — швидкий старт, але додаткова складність навчання.
3. **JDK `com.sun.net.httpserver` + `java.net.http.HttpClient`** — нуль зовнішніх залежностей, повний контроль над пулом (64 потоки).

## Рішення
Варіант 3. Синхронний HTTP/JSON між `MainService` (:9000) і `ExternalService` (:9001); JUnit 5 для тестів, Log4j 2 для логів, Maven для збірки.

## Наслідки
- (+) Мінімум залежностей (SCA стосується лише Log4j), відтворюваний bottleneck.
- (−) JSON парсинг вручну (regex), немає валідації і маршрутизації — крихкий контракт.
- (−) Не production-grade; для реального сервісу — переглянути (новий ADR, цей позначити superseded).

## Див. також

- [SDD](../sdd.md)
- [ISD](../isd.md)
- [ADR-0002](0002-retry-fallback-value-objects.md)
- [ADR-0004](0004-api-first-openapi.md)
