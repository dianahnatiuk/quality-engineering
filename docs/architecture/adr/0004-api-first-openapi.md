---
owner: dianahnatiuk
status: published
review_date: 2027-05-21
adr_status: accepted
tags: [architecture, api]
---

# ADR-0004: API-first: OpenAPI 3 як єдине джерело істини

- **Статус:** accepted
- **Дата:** 2026-11-27
- **Власник:** dianahnatiuk

## Контекст

Контракт `MainService` описаний у таблиці SDD §4, а обробники написані вручну на `com.sun.net.httpserver`
з regex-парсингом JSON (див. ADR-0001), тобто контракт крихкий і ніде не перевіряється машиною.

## Розглянуті альтернативи

1. Code-first (анотації Springdoc/Swagger): не підходить, у проєкті немає фреймворка.
2. Опис у SDD вручну: легко розсинхронізується з кодом.
3. **API-first: `docs/api/openapi.yaml` (OpenAPI 3) як SSOT**: з нього рендериться Swagger UI, генерується SDK і виконується contract-тест.

## Рішення

Варіант 3. Контракт версіонується за SemVer, лінтується Spectral (0 errors), довідка підключається
до сайту тегом `<swagger-ui src="openapi.yaml"/>`, відповідність живому API перевіряється
«Try it out» або Schemathesis.

## Наслідки

- (+) Довідка не може розійтися зі специфікацією; SDK генерується автоматично.
- (−) Розбіжність між контрактом і кодом (дрейф) вважається дефектом документації й фіксується у звіті.
- (−) Код і контракт треба оновлювати разом (правило docs-or-don't-merge).

## Див. також

- [ADR-0001](0001-java-jdk-http-stack.md)
- [ADR-0003](0003-documentation-as-code.md)
- [SDD §4](../sdd.md)
- [Довідка API](../../api/index.md)
