---
owner: dianahnatiuk
status: published
review_date: 2027-05-21
tags: [architecture]
---

# SDD — System Design Document

**Система:** навчальний сервіс замовлень (labs3). **Власник:** dianahnatiuk. **Статус:** актуальний на 2026-11-22.
Інфраструктура: [isd.md](isd.md). Рішення: [ADR-0001](adr/0001-java-jdk-http-stack.md), [ADR-0002](adr/0002-retry-fallback-value-objects.md).

## 1. C4 — діаграма контейнерів

```mermaid
C4Container
  title labs3 — контейнери
  Person(user, "Користувач / QA", "curl, requests.http, LoadTest")
  System_Boundary(sys, "labs3") {
    Container(main, "MainService", "Java 21, JDK HttpServer, :9000", "GET /api/order/{id}, POST /control")
    Container(ext, "ExternalService (Pricing)", "Java 21, JDK HttpServer, :9001", "GET /price/{id}, fault injection")
    Container(checkout, "CheckoutService (lab8)", "Java, бібліотека", "Оркестрація замовлення через порти")
    Container(sim, "FinancialSimulator (lab9)", "Java CLI", "TDD, Principal, NPV, Quality Gate")
    Container(tools, "tools/*", "Java source-launcher", "ComplexityMeter, HotspotMatrix, CkMetrics")
  }
  System_Ext(sonar, "SonarCloud", "Метрики якості")
  System_Ext(gha, "GitHub Actions", "hotspots.yml")
  Rel(user, main, "HTTP/JSON")
  Rel(main, ext, "HTTP/JSON + X-Api-Key")
  Rel(sim, sonar, "report.json (fetch-report)")
  Rel(gha, tools, "збирає й запускає")
```

Сховищ даних немає: `ExternalService` імітує БД (семафор `DB_POOL_SIZE=4`), знімки метрик — файли в `docs/`.

## 2. Компоненти

| Компонент | Відповідальність | Взаємодіє з (залежності) | Розгортання (ISD) |
|---|---|---|---|
| `lab2.service.MainService` | Критичний ендпоінт `GET /api/order/{id}`; перемикач resilience `POST /control`; readiness `GET /api/health` (перевіряє `ExternalService`) | → `ResilientPricingClient`, → `ExternalService`, `PricingClientConfig` | [isd §2](isd.md#2-середовища) |
| `lab2.resilience.ResilientPricingClient` | Стратегія baseline/resilient (Lookup Table), Retry+backoff, Fallback | ← `MainService`; → `DependencyCall`, `ResilienceConfig`, `RetryPolicy`, `RetryContext`, `CallResult` | [isd §2](isd.md#2-середовища) |
| `lab2.service.ExternalService` | Pricing Service: `GET /price/{id}`, режими `normal/delay/error500` | ← `MainService` | [isd §2](isd.md#2-середовища) |
| `lab2.config.PricingClientConfig` | Ключ `PRICING_API_KEY` лише зі змінної середовища | ← `MainService` | [isd §3](isd.md#3-змінні-середовища-без-секретів) |
| `lab2.loadtest.LoadTest` | Навантажувальний тест, p95/SLO | → `MainService` | локально |
| `lab8.service.CheckoutService` | Тонкий оркестратор `placeOrder` / `cancelOrder` (DIP, DI) | → `StockReserver`, `OrderPricer`, `PaymentProcessor`, `OrderFulfiller` (порти) | бібліотека, [isd §2](isd.md#2-середовища) |
| `lab8.service.FulfillmentService` | Інвойс/кредит-нота, e-mail+SMS, бали лояльності | ← `CheckoutService` (як `OrderFulfiller`); → `InvoicePort`, `MessageChannel`×2, `LoyaltyPort` | бібліотека |
| `lab8.service.{Pricing,Payment,Stock}Service` | Реалізації портів `OrderPricer`, `PaymentProcessor`, `StockReserver` | ← `CheckoutService`; → `lab8.infra.*` | бібліотека |
| `lab8.infra.*` | Адаптери (PaymentGateway, EmailSender, SmsSender, TaxCalculator…) | ← сервіси lab8 | бібліотека |
| `lab8.report.ReportEngine` | Композиція звітів (`AuditedReportService`, `PremiumReportService`) | `ReportService` | бібліотека |
| `lab4.*` | Згода, анонімізація, експорт даних, `PiiSanitizer` | `Order`, `UserProfile`, `UserConsent` | бібліотека |
| `lab9.FinancialSimulator` | Фінансова модель техборгу | ← `docs/lab9/report.json` (SonarCloud) | [isd §2](isd.md#2-середовища) |
| `tools/*` | Метрики складності, churn, hotspots, CK | ← CI `hotspots.yml` | CI |

## 3. Модель даних

Персистентної БД немає. Ключові структури:

```mermaid
erDiagram
  ORDER ||--o{ ORDER_LINE : містить
  ORDER ||--|| QUOTE : "оцінюється"
  QUOTE ||--|| ORDER_RESULT : "дає"
  ORDER { string id string email string phone }
  QUOTE { double total }
  ORDER_RESULT { string status string reference }
  CALL_RESULT { bool success bool degraded double price int attempts int statusCode string message double elapsedMs }
```
(Повні поля records `Order`, `OrderLine`, `Region` — див. `src/main/java/lab8/model/`; тут наведено лише ті, що використовуються в коді оркестраторів.)

## 4. API-контракти

| Контракт | Запит | Відповідь |
|---|---|---|
| MainService | `GET :9000/api/order/{id}` | 200 `{"orderId","price","degraded","attempts","message"}`; помилка: `{"orderId","error","attempts"}` з кодом з `CallResult.statusCode` |
| MainService | `POST :9000/control` `{"resilience":true\|false}` | 200 `{"resilienceEnabled":bool}` |
| MainService | `GET :9000/api/health` | 200 `{"status":"UP","pricing":"UP"}`; 503 `{"status":"DEGRADED","pricing":"DOWN"}`, якщо `GET :9001/control` недоступний (тайм-аут 300 мс) |
| ExternalService | `GET :9001/price/{id}` | 200 `{"id","price"}`; 500 `{"error":...}` у режимі `error500` |
| ExternalService | `GET\|POST :9001/control` `{"mode":"normal\|delay\|error500","delayMs":1500}` | 200 `{"mode","delayMs"}` |
| `CheckoutService` (Java API) | `placeOrder(Order)` / `cancelOrder(Order)` | `OrderResult.ok(...)` або `failed("out of stock" \| "payment declined" \| "refund held")` |

## Див. також

- [ISD](isd.md)
- [ADR-0001](adr/0001-java-jdk-http-stack.md)
- [ADR-0002](adr/0002-retry-fallback-value-objects.md)
- [ADR-0003](adr/0003-documentation-as-code.md)
- [Матриця аудиторій](audience-matrix.md)
- [API-довідка](../api/index.md)
- [Тести](../developer/testing.md)
