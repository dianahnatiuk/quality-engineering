---
owner: dianahnatiuk
status: published
review_date: 2027-02-20
tags: [ops]
---

# Тести проєкту (довідник для QA)

**Власник:** dianahnatiuk. **Цикл перегляду:** 90 днів. Запуск усіх тестів: `mvn test` (JUnit 5).
Увага: `LoadTestCharacterizationTest` піднімає сервіси на портах 9000/9001 — зупиніть `ExternalService`/`MainService` у IDE перед запуском.

| Модуль | Клас тесту | Що перевіряє (за назвою класу; звірте з кодом) |
|---|---|---|
| lab2 | `PricingClientConfigTest` | читання ключа `PRICING_API_KEY` зі середовища |
| lab2 | `LoadTestCharacterizationTest`, `LoadTestUnitTest` | поведінку навантажувального тесту (характеризаційні та модульні) |
| lab2 | `ResilientPricingClientTest`, `ResilientPricingClientBehaviourTest` | Retry/Fallback, режими baseline та resilient |
| lab2 | `BackoffMutationTest` | чутливість до мутацій у логіці backoff |
| lab2 | `RetryValueObjectsTest` | незмінні `RetryPolicy`/`RetryContext` (ADR-0002) |
| lab4 | `ConsentEngineTest` | рішення за згодою користувача |
| lab4 | `AnonymizationTest`, `DataExportTest` | анонімізацію та експорт даних |
| lab4 | `SecureLoggingTest` | відсутність PII у логах (`PiiSanitizer`) |
| lab5 | `CoverageGamingDemoTest` | демонстрація «накрученого» покриття (навчальний приклад) |
| lab8 | `CheckoutServiceTest`, `PricingServiceTest` (`lab8/service`) | оркестрацію checkout та розрахунок ціни через порти |
| lab8 | `ReportCompositionTest` (`lab8/report`) | композицію звітів (ADR-стиль «композиція замість наслідування») |
| lab8 | `Lab8TestWiring` | допоміжне складання залежностей для тестів (не тест) |

Контракти поведінки HTTP — `docs/architecture/sdd.md` §4 і `requests.http`. Відтворення збою залежності: `POST :9001/control` `{"mode":"delay|error500","delayMs":1500}`.
Пробіл: тестів на `GET /api/health` немає; додати разом з наступною зміною `MainService`.

## Див. також

- [SDD §4 (контракти)](../architecture/sdd.md)
- [API-довідка](../api/index.md)
- [Регламент підтримки](maintenance.md)
- [CONTRIBUTING](CONTRIBUTING.md)

[broken link](nonexistent.md)

[Missing page](nonexistent.md)
