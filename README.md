# labs3 — навчальний сервіс замовлень

**Що це:** сервіс, що повертає ціну замовлення (`GET /api/order/{id}`) від зовнішнього Pricing Service зі стійкістю до збоїв (Retry + Fallback). Поруч — модулі ЛР№4–9: приватність даних, рефакторинг замовлення (checkout), аудит метрик, фінансова модель техборгу.
**Для кого:** розробники та QA навчального курсу з якості ПЗ; бізнес-цінність — демонстрація надійності та вимірюваної якості коду.
**Стек:** Java 21, Maven, JUnit 5, Log4j 2 (2.26.1).

## Швидкий старт (новачок)
1. `git clone https://github.com/dianahnatiuk/quality-engineering.git`, `git checkout lab3`, `cd labs3` (робота ведеться в гілці `lab3`).
2. Скопіюйте `.env.example` у `.env`, вкажіть `PRICING_API_KEY`.
3. `mvn test` (спершу зупиніть сервіси на портах 9000/9001).
4. Запустіть у IDEA `lab2.service.ExternalService` (:9001), потім `lab2.service.MainService` (:9000).
5. `GET http://127.0.0.1:9000/api/order/42` (або `requests.http`).
6. Перевірка готовності: `GET http://127.0.0.1:9000/api/health` повертає 200 `{"status":"UP","pricing":"UP"}`, а якщо Pricing Service (:9001) не запущено — 503 `{"status":"DEGRADED","pricing":"DOWN"}`.

## Документація
| Питання | Документ |
|---|---|
| Як влаштовано? | [docs/sdd.md](docs/sdd.md) |
| Де і як розгорнуто, CI, RTO/RPO? | [docs/isd.md](docs/isd.md) |
| Чому такі рішення? | [docs/architecture/adr/](docs/architecture/adr/) |
| Хто і коли оновлює документи? | [docs/maintenance.md](docs/maintenance.md) |
| Які тести є і як їх запустити? | [docs/testing.md](docs/testing.md) |
| Передача системи команді супроводу | [docs/handover.md](docs/handover.md) |
| Сценарій захисту ЛР№3 | [docs/DEMO.md](docs/DEMO.md) |
| ЛР№8 / ЛР№9 | [LAB8-README.md](LAB8-README.md), [LAB9-README.md](LAB9-README.md) |

## Команди
```
mvn test
java -Dstdout.encoding=UTF-8 tools/ComplexityMeter.java src/main/java --fail-over   # quality gate
scripts\sca-audit.cmd        # SCA (OSV-Scanner)
scripts\secret-scan.cmd staged | history
```
Git-теги: `lab2-final`, `lab3-baseline`, `lab3-refactor-before|after`, `lab3-sca-before|after`, `lab3-secrets-ready`, `lab3-docs`, `lab3-ready`.
