# Лабораторна робота №10 — звіт

Інженерний аудит документації, архітектурний паспорт (SDD, ISD, ADR), супровід і Handover. Виконавець: dianahnatiuk. Гілка: `lab10`.

Позначки **[ВСТАВТЕ …]** — значення з вашого терміналу (хеші комітів, вивід `mvn test`, метрики).


## 1. Інвентаризація, метрики актуальності, діагноз і вердикти (Завдання 1)

### ЛР№10, Завдання 1 — Інвентаризаційний аудит документації

Аудитор: dianahnatiuk. Дата аудиту: 2026-11-22. Гілка: `lab10` (від `lab3`). Метрики: [metrics-log.md](metrics-log.md) (скрипт `scripts/lab10/audit-metrics.ps1`).

#### 1. Інвентаризаційний реєстр

Тип: **П** — продукт («жива»), **Пр** — процес (історичний запис). Категорія: Т — технічна, А — архітектурна, Е — експлуатаційна.
Аудиторії: Н — новачок/розробник, QA, DevOps, Біз.

| # | Документ | Розташування | Тип | Кат. | Аудиторія | Власник | Потреби, що НЕ покриті |
|---|---|---|---|---|---|---|---|
| 1 | README.md (до ЛР№10) | `README.md` | П | Е | Н | dianahnatiuk | Біз (призначення), DevOps (CI, відкат), QA; немає lab4/8/9 |
| 2 | LAB8-README.md | корінь | Пр | Е | Н | dianahnatiuk | Біз, QA, DevOps |
| 3 | LAB9-README.md | корінь | П | Т/Е | Н, Біз | dianahnatiuk | DevOps (відкат), QA |
| 4 | DEMO.md | `docs/DEMO.md` | Пр | Е | Н, QA | dianahnatiuk | DevOps, Біз |
| 5 | REPORT.md (звіт ЛР№5, GQM) | `docs/REPORT.md` | Пр | Т | Н | dianahnatiuk | Біз, DevOps |
| 6 | Звіти надійності/стабільності | `docs/lab5/*.md, *.csv` | Пр | Т | QA | dianahnatiuk | Біз, DevOps |
| 7 | Звіт і hotspots ЛР№7 | `docs/lab7/*` | Пр | А | Н, QA | dianahnatiuk | Біз, DevOps |
| 8 | Звіт ЛР№8 + Sonar-дампи, метрики, логи | `docs/lab8/**` | Пр | А | Н | dianahnatiuk | Біз, DevOps |
| 9 | Знімки етапів ЛР№8 | `scripts/lab8/stages/01…06` | Пр | А | Н | dianahnatiuk | усі (це копії коду) |
| 10 | Ledger, звіт, report.json ЛР№9 | `docs/lab9/*` | Пр | Т | Біз, Н | dianahnatiuk | QA, DevOps |
| 11 | TRIAGE.md (SCA) | `docs/sca/TRIAGE.md` | П | Е | DevOps, Н | dianahnatiuk | Біз, QA |
| 12 | Метрики before/after | `docs/metrics/*.txt` | Пр | Т | Н | dianahnatiuk | Біз, DevOps, QA |
| 13 | pom.xml | `pom.xml` | П | Е | Н, DevOps | dianahnatiuk | Біз, QA |
| 14 | .env.example, .gitleaks.toml, .gitignore | корінь | П | Е | Н, DevOps | dianahnatiuk | Біз, QA |
| 15 | requests.http | корінь | П | Т | QA, Н | dianahnatiuk | DevOps, Біз (лише lab2?) |
| 16 | CI-конвеєр | `.github/workflows/hotspots.yml` | П | Е | DevOps | dianahnatiuk | Біз, QA |
| 17 | Hook і скрипти | `scripts/hooks/pre-commit`, `scripts/*.cmd/sh` | П | Е | DevOps, Н | dianahnatiuk | Біз, QA |
| 18 | Javadoc/коментарі в коді | `src/main/java/**` | П | Т | Н, QA | dianahnatiuk | Біз, DevOps |
| 19 | Повідомлення комітів (15 на `lab3`) | `git log` | Пр | — | Н | dianahnatiuk | Біз, QA, DevOps |
| 20 | Згенеровані артефакти | `build/lab5/reliability/**`, `raw_*.txt`; дублі: корінь `report.json`, `sonar-ck-fixed.ps1` | Пр | — | — (ніхто) | dianahnatiuk | — |

Задачі трекера: Issues у репозиторії не ведуться (вкладка Issues є, записи не надані) — окремий носій знань не виявлено.

#### 2. Лог метрик актуальності

Зняті командами Git CLI 2026-11-22 (HEAD `c7877c8`, гілка `lab10`); повний вивід скрипта `scripts/lab10/audit-metrics.ps1` — у [metrics-log.md](metrics-log.md).

```powershell
git log -1 --format=%cs -- <файл>                        # Last Updated Age
git log --oneline <hash>..HEAD -- src tools              # Code-Doc Change Ratio (зміни коду після останнього коміту документа)
git grep -l -F <ім'я файлу> -- . ":(exclude)<файл>"      # Access Evidence (вхідні посилання)
git log --oneline -- src/main/java/<lab> ; git log --oneline -- docs/<lab> ; git shortlog -sn HEAD -- <шлях>
git ls-files build target                                # відстежувані згенеровані файли
```

| Документ | Останній коміт | Вік, днів | Змін коду без оновлення | Вхідні посилання | Оцінка |
|---|---|---|---|---|---|
| README.md | 2026-11-02 | 20 | 15 | 5 | норма за порогами; 15 з 20 — 75% порога |
| docs/DEMO.md | 2026-11-02 | 20 | 15 | 3 | те саме |
| docs/sca/TRIAGE.md | 2026-11-02 | 20 | 15 | 5 | те саме |
| requests.http | 2026-11-02 | 20 | 15 | 3 | те саме |
| docs/REPORT.md, docs/lab5/*.md | 2026-11-02 | 20 | 15 | 3–5 | історичні записи |
| pom.xml, .env.example, .gitignore, .gitleaks.toml, pre-commit | 2026-11-02 | 20 | 15 | 5–11 | норма |
| .github/workflows/hotspots.yml | 2026-11-09 | 13 | 2 | 2 | норма |
| docs/lab7/REPORT.md, hotspots.md | 2026-11-09 | 13 | 2 | 3–5 | норма |
| LAB8-README.md, docs/lab8/REPORT.md | 2026-11-08 | 14 | 9 | 1 / 5 | норма |
| LAB9-README.md, docs/lab9/* | 2026-11-21 | 1 | 0 | 1–4 | норма за метриками |

Модулі:

| Модуль | Коміти коду | Коміти `docs/<lab>` | Автори |
|---|---|---|---|
| lab2 | 6 | 0 | 1 |
| lab4 | 1 | 0 | 1 |
| lab8 | 6 | 8 | 1 |
| lab9 | 1 | 1 | 1 |

Згенеровані файли в Git: **20** (`build/lab5/reliability/**`: 4 копії `ResilientPricingClient.java` + 16 `raw_*.txt`).

**Висновки за метриками**
1. **Вік:** максимум 20 днів — жоден документ не досяг порога 90 днів. Decay за віком не виявлено.
2. **Code-Doc Change Ratio:** максимум 15 змін коду без оновлення документа, поріг структурного дрейфу (>20) не перевищено; найближче до нього README, DEMO, TRIAGE, requests.http (15). У Завданні 3 краш-тест має дати відчутне зростання.
3. **Метрики сліпі до змісту.** LAB9-README.md оновлено вчора (вік 1 день, 0 змін коду), але має зламане посилання `REPORT.md` → `Report.md` (D3). Свіжість файлу не доводить його правдивість; Decay доводиться порівнянням зі станом системи (розділ 3).
4. **Dark zones:** `lab2` (6 комітів коду) і `lab4` мають 0 комітів у `docs/<lab>` — окремої документації немає, тільки README/DEMO. Це пряма вразливість для Bus Factor (Завдання 3).
5. **Access Evidence (проксі):** кожен документ має ≥1 вхідного посилання, тобто формально «мертвих» (0 посилань) серед перелічених немає. Найслабші: `LAB8-README.md` (1) і `docs/lab9/Report.md` (1). Але більшість посилань — з інших звітів ЛР, а не від користувачів, тому проксі недостатній; рішення про Dead ґрунтується ще й на відсутності споживача в поточних процесах (CI, README, hook).

#### 3. Діагноз антипатернів

##### Documentation Decay (документ описує неіснуючу систему)

| # | Документ | Докази розбіжності |
|---|---|---|
| D1 | README.md (до ЛР№10) | Таблиця тегів: `refactor-before`, `sca-after`…; реальні теги (`git tag`): `lab3-refactor-before`, `lab3-sca-after`…. Описує тільки `lab2`, хоча є lab4/8/9; «Структура» не містить `lab8`, `lab9`; «`src/test/java/lab2`» — тести є ще в lab4, lab5, lab8; є особиста примітка «у вас вже є JDK 23». |
| D2 | docs/DEMO.md | `git checkout main` — на GitHub `main` має іншу історію (без спільного предка з `lab3`), робоча гілка — `lab3`. `git checkout refactor-before` не спрацює: тег називається `lab3-refactor-before`. Версія Log4j `2.24.3` — звірити з `pom.xml`. |
| D3 | LAB9-README.md | Посилається на `docs/lab9/REPORT.md`, у репозиторії `docs/lab9/Report.md` (на Linux/CI — зламане посилання); `docs/lab9/screenshots/` у `git ls-files` відсутня. |
| D4 | Javadoc `ResilientPricingClient` | Клас-коментар каже «Рефакторинг для ЛР№6: Lookup Table», але клас реалізує Retry/Fallback на Value Objects (ЛР№7); поведінка в Javadoc не описана. |
| D5 | LAB8-README.md | Інструкція «розпакуй архів у корінь» і «створи 6 комітів» — одноразова дія, уже виконана (коміти `c5c8bc9…975fd04`); «Java 17+» суперечить README (Java 21). |
| D6 | docs/sca/TRIAGE.md, pom.xml | Звірити версію Log4j з фактичною в `pom.xml` (на GitHub `main` є коміт «bump log4j to 2.26.1»; у `lab3` його немає). |

##### Dead Documentation (існує, але без споживача)

| # | Артефакт | Обґрунтування |
|---|---|---|
| X1 | `scripts/lab8/stages/01…06` | Копії коду й метрик; історія вже в комітах ЛР№8. `git grep` показав посилання лише з `LAB8-README.md` і `scripts/lab8/make-lab8-commits.sh` — одноразового інструмента, що створював ці коміти. Разом зі `stages/` мертвими стають `make-lab8-commits.sh` і `after-stage.sh`. |
| X2 | `build/lab5/reliability/**`, `raw_*.txt` | Згенеровані вихідні дані, вивід збірки; **підтверджено**: `git ls-files build` показує 20 відстежуваних файлів, `git check-ignore` порожній (`build/` не ігнорувався). Згенеровані `scripts/lab5/reliability.sh`; на них посилаються лише історичні звіти `docs/REPORT.md`, `docs/lab5/reliability-results.md`, `docs/lab7/churn.txt` — дані відтворюються скриптом. Прибрати з Git (`git rm -r --cached build`), додати `build/` у `.gitignore`. |
| X3 | корінь `report.json`, `sonar-ck-fixed.ps1` | Дублікати `docs/lab9/report.json` і `scripts/lab8/sonar-ck.ps1`. |
| X4 | `docs/lab7/hotspots.*`, `churn.txt`, `complexity.csv` | Сирі дампи; CI (`hotspots.yml`) щоразу створює їх як артефакт. Окремо `docs/lab8/sonar/*.json`: `git grep` показав посилання з `docs/lab8/REPORT.md`, а відтворити їх можна лише з живим SonarQube (`scripts/lab8/sonar-ck.*`) — **переглянуто вердикт: залишити як deprecated**, а не видаляти. |
| X5 | Корінь `main` на GitHub | Немає README, історія відокремлена; новачок бачить «Add a README». |

Підтвердження «без споживача»: для X1 і X2 перевірте `git grep -l "scripts/lab8/stages"` та `git grep -l "build/lab5"` (очікується: лише `LAB8-README.md` і звіти), плюс ваше свідчення (питання колег, чат, задачі за останній місяць). **Заповніть:** [ ] хто звертався до документів за 30 днів: ______ . Єдиний автор і єдиний споживач у репозиторії — ви, тож «споживач» = згадка в звіті/захисті.

#### 4. Матриця вердиктів

Вердикти: **оновити** (включно з «планово за регламентом»), **видалити**, **deprecated** (залишити як архівний запис із позначкою «не підтримується»).

| # | Артефакт | Діагноз | Вердикт | Дія |
|---|---|---|---|---|
| 1 | README.md | Decay D1 | **оновити** | переписано в Завданні 2 (`README.md`) |
| 2 | LAB8-README.md | Decay D5 | **deprecated** | банер «архів ЛР№8», не підтримується |
| 3 | LAB9-README.md | Decay D3 | **оновити** | виправити `REPORT.md` → `Report.md`, прибрати `screenshots/` |
| 4 | docs/DEMO.md | Decay D2 | **оновити** | `main` → `lab3`; теги з префіксом `lab3-` |
| 5 | docs/REPORT.md | історичний запис | **deprecated** | банер «архів ЛР№5» |
| 6 | docs/lab5/* | історичний запис | **deprecated** | банер/папка `docs/archive/` |
| 7 | docs/lab7/REPORT.md | історичний запис | **deprecated** | як вище |
| 8 | docs/lab7/hotspots.*, churn, complexity | Dead X4 | **видалити** | відновлюється CI |
| 9 | docs/lab8/REPORT.md, metrics, logs | історичний запис | **deprecated** | доказ ЛР№8 |
| 10 | docs/lab8/sonar/*.json | Dead X4 → переглянуто | **deprecated** | на них посилається звіт ЛР№8, відтворення потребує SonarQube |
| 11 | scripts/lab8/stages/* | Dead X1 | **видалити** | історія в комітах `c5c8bc9…975fd04` |
| 12 | docs/lab9/{Report.md,FINANCIAL_LEDGER.md,report.json} | історичний запис | **deprecated** | знімок на дату запуску |
| 13 | корінь report.json, sonar-ck-fixed.ps1 | Dead X3 | **видалити** | дублікати |
| 14 | build/lab5/**, raw_*.txt | Dead X2 | **видалити** | `git rm -r --cached`, `.gitignore` |
| 15 | docs/sca/TRIAGE.md | Decay D6 (перевірити) | **оновити** | узгодити версію Log4j |
| 16 | docs/metrics/before|after.txt | історичний запис | **deprecated** | доказ ЛР№3 |
| 17 | pom.xml, .env.example, .gitleaks.toml, .gitignore | актуальні | **оновити** (планово) | у регламент; `.gitignore` + `build/` |
| 18 | requests.http | неповний (перевірити) | **оновити** | додати запити `/control`, `/price` |
| 19 | hotspots.yml, pre-commit | актуальні | **оновити** (планово) | у регламент, ISD §5 |
| 20 | Javadoc ResilientPricingClient | Decay D4 | **оновити** | описати Retry/Fallback + посилання на ADR-0002 |
| 21 | Повідомлення комітів | історичний запис | **deprecated** | не переписувати; формат — Conventional Commits |

#### 5. Як застосувати (PowerShell)
```powershell
git checkout -b lab10
git rm -r --cached build            # X2, якщо build/ відстежується
git rm -r scripts/lab8/stages report.json sonar-ck-fixed.ps1
git rm scripts/lab8/make-lab8-commits.sh scripts/lab8/after-stage.sh   # мертві разом зі stages/
# (видалення зроблено у кроці 2 лабораторної: «Матриця вердиктів» -> дії)
git commit -m "docs(audit): apply Task 1 verdicts (remove dead, mark deprecated)"
```
Для deprecated додайте першим рядком документа: `> **DEPRECATED (2026-11-22):** архівний запис ЛР№N, не підтримується.`


## 2. Архітектурний паспорт (Завдання 2)

### SDD — System Design Document

**Система:** навчальний сервіс замовлень (labs3). **Власник:** dianahnatiuk. **Статус:** актуальний на 2026-11-22.
Інфраструктура: [isd.md](isd.md). Рішення: [ADR-0001](architecture/adr/0001-java-jdk-http-stack.md), [ADR-0002](architecture/adr/0002-retry-fallback-value-objects.md).

#### 1. C4 — діаграма контейнерів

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

#### 2. Компоненти

| Компонент | Відповідальність | Взаємодіє з (залежності) | Розгортання (ISD) |
|---|---|---|---|
| `lab2.service.MainService` | Критичний ендпоінт `GET /api/order/{id}`; перемикач resilience `POST /control` | → `ResilientPricingClient`, → `ExternalService`, `PricingClientConfig` | [isd §2](isd.md#2-середовища) |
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

#### 3. Модель даних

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

#### 4. API-контракти

| Контракт | Запит | Відповідь |
|---|---|---|
| MainService | `GET :9000/api/order/{id}` | 200 `{"orderId","price","degraded","attempts","message"}`; помилка: `{"orderId","error","attempts"}` з кодом з `CallResult.statusCode` |
| MainService | `POST :9000/control` `{"resilience":true\|false}` | 200 `{"resilienceEnabled":bool}` |
| ExternalService | `GET :9001/price/{id}` | 200 `{"id","price"}`; 500 `{"error":...}` у режимі `error500` |
| ExternalService | `GET\|POST :9001/control` `{"mode":"normal\|delay\|error500","delayMs":1500}` | 200 `{"mode","delayMs"}` |
| `CheckoutService` (Java API) | `placeOrder(Order)` / `cancelOrder(Order)` | `OrderResult.ok(...)` або `failed("out of stock" \| "payment declined" \| "refund held")` |

### ISD — Infrastructure Specification Document

**Власник:** dianahnatiuk. **Статус:** актуальний на 2026-11-22. Компоненти: [sdd.md](sdd.md).

#### 1. Топологія розгортання
Локальна (JVM-процеси на одній машині) + хмарний CI (GitHub Actions у Docker-контейнері). Контейнерного/хмарного runtime для сервісів немає.

#### 2. Середовища

| Середовище | Де | Що запущено |
|---|---|---|
| dev | ноутбук розробника, IntelliJ IDEA, JDK 21+ | `ExternalService` (:9001), `MainService` (:9000), `LoadTest`, `FinancialSimulator` |
| test | `mvn test` (JUnit 5) локально та в CI | тести піднімають сервіси на 9000/9001 — зупиніть їх у IDE перед запуском |
| production | відсутнє (навчальний проєкт) | — |

Порядок підняття: 1) `ExternalService` :9001, 2) `MainService` :9000 (залежить від :9001), 3) клієнти. Відкат: `git checkout <тег>` (теги `lab2-final`, `lab3-*`) і перезапуск у тому ж порядку.

#### 3. Змінні середовища (без секретів)

| Змінна | Компонент | Призначення |
|---|---|---|
| `PRICING_API_KEY` | `MainService` | ключ Pricing Service (шаблон `.env.example`, `.env` в `.gitignore`) |
| `SONAR_PROJECT_KEY` | `fetch-report` | ключ проєкту SonarCloud |
| `HOURLY_RATE` (40), `OVERLOAD_COEFF` (1.3), `DISCOUNT_RATE` (0.01) | `FinancialSimulator` | параметри моделі |
| `CHURN_SINCE`, `OUT_DIR` | CI | вікно churn (90 днів), каталог звіту |

#### 4. Сховища даних
БД немає. Стан: Git-репозиторій `dianahnatiuk/quality-engineering`, `docs/**` (знімки метрик). Імітація БД — семафор `DB_POOL_SIZE=4` в `ExternalService`.

#### 5. CI/CD (`.github/workflows/hotspots.yml`)

| Параметр | Значення |
|---|---|
| Тригери | `push`, `pull_request` |
| Середовище | `ubuntu-latest`, контейнер `eclipse-temurin:21-jdk` |
| Стадії | install git → checkout (`fetch-depth: 0`) → safe.directory → компіляція `ComplexityMeter`+`HotspotMatrix` → complexity CSV → churn з `git log` → Hotspots matrix → upload artifact |
| Quality Gates | у CI немає; локально `ComplexityMeter --fail-over` (Cognitive>15 або Cyclomatic>10 → код 1) та pre-commit hook Gitleaks |

#### 6. Моніторинг і резервне копіювання

| Аспект | Рішення |
|---|---|
| Моніторинг | логи Log4j 2; поля `attempts`, `degraded` у відповіді API; звіт hotspots як CI-артефакт |
| Резервне копіювання | `git push` у GitHub (remote `origin`) |
| **RPO** | 0 — персистентних даних немає; втрата обмежена незапушеними комітами |
| **RTO** | ≤ 30 хв: `git clone` + `mvn test` + запуск двох сервісів |

### ADR-0001: Стек Java 21 + вбудований JDK HTTP (без фреймворка)

- **Статус:** accepted
- **Дата:** 2026-11-22 (задокументовано заднім числом: рішення прийнято у ЛР№2, коміт `Lab 2: resilience, load test, fault injection`)
- **Власник:** dianahnatiuk

#### Контекст
Потрібен мінімальний сервіс із зовнішньою залежністю для вимірювання Performance та Reliability (ISO 25010) і подальшого аудиту коду. Обмеження: навчальний проєкт, один розробник, прозора поведінка потоків.

#### Розглянуті альтернативи
1. Spring Boot — зручно, але приховує пул потоків і тайм-аути, велика поверхня залежностей (ризик SCA).
2. Quarkus / Micronaut — швидкий старт, але додаткова складність навчання.
3. **JDK `com.sun.net.httpserver` + `java.net.http.HttpClient`** — нуль зовнішніх залежностей, повний контроль над пулом (64 потоки).

#### Рішення
Варіант 3. Синхронний HTTP/JSON між `MainService` (:9000) і `ExternalService` (:9001); JUnit 5 для тестів, Log4j 2 для логів, Maven для збірки.

#### Наслідки
- (+) Мінімум залежностей (SCA стосується лише Log4j), відтворюваний bottleneck.
- (−) JSON парсинг вручну (regex), немає валідації і маршрутизації — крихкий контракт.
- (−) Не production-grade; для реального сервісу — переглянути (новий ADR, цей позначити superseded).

### ADR-0002: Retry з backoff + Fallback на незмінних Value Objects

- **Статус:** accepted
- **Дата:** 2026-11-07 (за історією Git: коміт `864ab69`; задокументовано 2026-11-22)
- **Власник:** dianahnatiuk

#### Контекст
Виклик Pricing Service може бути повільним або повертати 5xx. Без захисту `MainService` віддає помилку 500. Цикл із мутабельним лічильником мав високу Chapin-складність (ЛР№7).

#### Розглянуті альтернативи
1. Без захисту (baseline) — простота, але збій залежності = збій користувача.
2. Circuit Breaker (Resilience4j) — потужніше, але нова залежність.
3. **Власні Retry(3, backoff) + Fallback ціни**, стан у незмінних `RetryPolicy` / `RetryContext` (рекурсія замість циклу).

#### Рішення
Варіант 3. Стратегія обирається Lookup Table (`Map<Boolean, Function>`), прапорець перемикається `POST /control {"resilience":...}`. При вичерпанні спроб — `degraded:fallback` з `cfg.fallbackPrice` і кодом 200.

#### Наслідки
- (+) Менша складність, тестованість (`Sleeper` підміняється), немає нових залежностей.
- (−) Fallback маскує збій: клієнт отримує 200 — потрібно дивитися на `degraded`.
- (−) Немає circuit breaker: при тривалій відмові кожен запит повторює всі спроби. Тоді — новий ADR (цей стане superseded).


## 3. Матриця покриття аудиторій і README

### Матриця покриття аудиторій (ЛР№10, Завдання 2)

Дата: 2026-11-22. Власник: dianahnatiuk. Паспорт: [README](../../README.md), [SDD](../sdd.md), [ISD](../isd.md), [ADR](../architecture/adr/).

| Аудиторія | Ключові питання | Документ-відповідь | Статус |
|---|---|---|---|
| Новачок | Як запустити проєкт локально? | `README.md` → «Швидкий старт» | було прогалиною (старий README описував лише ЛР№3, теги без `lab3-`) → **закрито** новим README |
| Новачок | Де документація і з чого почати? | `README.md` → «Документація» | **закрито** |
| Розробник | З якими компонентами взаємодіє мій модуль? | `docs/sdd.md` §1–2 (C4, таблиця залежностей) | покрито |
| Розробник | Чому прийнято саме такі рішення? | `docs/architecture/adr/0001`, `0002` | покрито |
| Розробник | Яка модель даних? | `docs/sdd.md` §3 | покрито (поля records lab8 — за кодом) |
| QA | Де описані контракти поведінки? | `docs/sdd.md` §4, `requests.http` | покрито |
| QA | Як відтворити збій залежності? | `docs/sdd.md` §4 (`POST :9001/control`: `delay`, `error500`) | покрито |
| QA | Які тести є і як їх запустити? | `docs/testing.md`, `README.md` → «Команди» | було прогалиною (переліку тестів не було) → **закрито** `docs/testing.md` |
| DevOps | Як розгорнути і відкотити реліз? | `docs/isd.md` §2 (порядок підняття, відкат за тегом) | покрито |
| DevOps | Які стадії CI і Quality Gates? | `docs/isd.md` §5 | покрито |
| DevOps | Які RTO/RPO? | `docs/isd.md` §6 | покрито |
| Бізнес | Що система робить і для кого? | `README.md` (перший абзац) | **закрито** |
| Бізнес | Яка вартість технічного боргу? | `LAB9-README.md`, `docs/lab9/FINANCIAL_LEDGER.md` (знімок на дату запуску) | покрито (знімок) |

Висновок: закрито 4 прогалини (новачок ×2, бізнес, QA); відкритих немає.

### labs3 — навчальний сервіс замовлень

**Що це:** сервіс, що повертає ціну замовлення (`GET /api/order/{id}`) від зовнішнього Pricing Service зі стійкістю до збоїв (Retry + Fallback). Поруч — модулі ЛР№4–9: приватність даних, рефакторинг замовлення (checkout), аудит метрик, фінансова модель техборгу.
**Для кого:** розробники та QA навчального курсу з якості ПЗ; бізнес-цінність — демонстрація надійності та вимірюваної якості коду.
**Стек:** Java 21, Maven, JUnit 5, Log4j 2 (2.26.1).

#### Швидкий старт (новачок)
1. `git clone https://github.com/dianahnatiuk/quality-engineering.git`, `git checkout lab3`, `cd labs3` (робота ведеться в гілці `lab3`).
2. Скопіюйте `.env.example` у `.env`, вкажіть `PRICING_API_KEY`.
3. `mvn test` (спершу зупиніть сервіси на портах 9000/9001).
4. Запустіть у IDEA `lab2.service.ExternalService` (:9001), потім `lab2.service.MainService` (:9000).
5. `GET http://127.0.0.1:9000/api/order/42` (або `requests.http`).

#### Документація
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

#### Команди
```
mvn test
java -Dstdout.encoding=UTF-8 tools/ComplexityMeter.java src/main/java --fail-over   # quality gate
scripts\sca-audit.cmd        # SCA (OSV-Scanner)
scripts\secret-scan.cmd staged | history
```
Git-теги: `lab2-final`, `lab3-baseline`, `lab3-refactor-before|after`, `lab3-sca-before|after`, `lab3-secrets-ready`, `lab3-docs`, `lab3-ready`.

### Тести проєкту (довідник для QA)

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

Контракти поведінки HTTP — `docs/sdd.md` §4 і `requests.http`. Відтворення збою залежності: `POST :9001/control` `{"mode":"delay|error500","delayMs":1500}`.
Пробіл: тестів на `GET /api/health` немає; додати разом з наступною зміною `MainService`.


## 4. Регламент підтримки документації

### Регламент підтримки документації

**Правило:** зміна коду = зміна документації. Жодне злиття в основну гілку без оновлення зачеплених документів.
Цикли: експлуатаційна — 90 днів, архітектурна — 180 днів (пороги Завдання 1).

| Документ | Власник | Цикл перегляду | Дата останнього перегляду | Наступний перегляд |
|---|---|---|---|---|
| `README.md` | dianahnatiuk | 90 днів | 2026-11-22 | 2027-02-20 |
| `docs/isd.md` | dianahnatiuk | 90 днів | 2026-11-22 | 2027-02-20 |
| `docs/sdd.md` | dianahnatiuk | 180 днів | 2026-11-22 | 2027-05-21 |
| `docs/architecture/adr/*` | dianahnatiuk | 180 днів (ADR не переписуються; застарілі → superseded) | 2026-11-22 | 2027-05-21 |
| `docs/maintenance.md` | dianahnatiuk | 90 днів | 2026-11-22 | 2027-02-20 |


## 5. Протокол краш-тесту Documentation Decay

### Протокол краш-тесту «Documentation Decay» (FAIL)

#### 1. Мета
Довести, що зміна поведінки без оновлення документації створює дрейф для кожної аудиторії паспорта.

#### 2. Контрольована зміна
Файл `src/main/java/lab2/service/MainService.java` (скрипт `scripts/lab10/apply-crash.ps1`): додано ендпоінт `GET /api/health`.
```diff
         server.createContext("/control", new ControlHandler());
+        server.createContext("/api/health", new HealthHandler());
...
+    private final class HealthHandler implements HttpHandler {
+        // GET http://127.0.0.1:9001/control, тайм-аут 300 мс
+        // 200 {"status":"UP","pricing":"UP"}  |  503 {"status":"DEGRADED","pricing":"DOWN"}
+    }
```
Повний diff: `docs/lab10/crash-diff.patch`. Результат `mvn test`: **[ВСТАВТЕ ВИВІД: Tests run / Failures]**.

#### 3. Коміт FAIL
`docs(audit): simulate documentation decay, FAIL` — хеш: **[git log --oneline -1]**. Коміт містить лише код, жодної документації.

#### 4. Доказ дрейфу за аудиторіями

| Аудиторія | Документ | Що каже документ | Що робить система | Доказ (команда) |
|---|---|---|---|---|
| Новачок, бізнес | `README.md` | після кроків 1–5 система працює; про перевірку готовності і стан DEGRADED не сказано | при недоступному Pricing Service `/api/health` повертає 503 | `git grep -n "api/health" -- README.md` → порожньо |
| Розробники, QA | `docs/sdd.md` §2, §4 | `MainService` має 2 ендпоінти (`/api/order/{id}`, `/control`) | у коді 3 контексти, додано `/api/health` з залежністю від `:9001/control` | `git grep -n "createContext" src/main/java/lab2/service/MainService.java` (3) проти SDD §4 (2); `git grep -n "api/health" -- docs/sdd.md` → порожньо |
| DevOps | `docs/isd.md` §2, §6 | порядок підняття `ExternalService` → `MainService`; моніторинг — логи Log4j | з'явилась перевірка готовності, що залежить від порядку підняття; моніторингу через health у ISD немає | `git grep -n "api/health" -- docs/isd.md` → порожньо |

Застереження: порядок підняття сервісів не змінювався, дрейф стосується відсутності опису readiness і нового контракту, а не помилкового порядку.

#### 5. Метрики до і після краш-тесту

| Метрика | До (`metrics-before-crash.md`) | Після (`metrics-after-crash.md`) |
|---|---|---|
| README.md: змін коду без оновлення | **[ВСТАВТЕ]** (очікується 0) | **[ВСТАВТЕ]** (очікується 1) |
| docs/sdd.md: те саме | **[ВСТАВТЕ]** | **[ВСТАВТЕ]** |
| docs/isd.md: те саме | **[ВСТАВТЕ]** | **[ВСТАВТЕ]** |
| docs/DEMO.md (для порівняння) | **[ВСТАВТЕ]** (очікується 15) | **[ВСТАВТЕ]** (очікується 16) |
| Last Updated Age паспорта | 0 днів | 0 днів (вік не змінюється — метрика сліпа до зміни) |

Висновок: показник зростає з 0 до 1, поріг структурного дрейфу (>20) не досягнуто. Decay доводиться прямими розбіжностями в п. 4; метрики підтверджують напрямок, але не масштаб.


## 6. Протокол відновлення (PASS)

### Протокол відновлення актуальності (PASS)

#### 1. Дії
Скрипт `scripts/lab10/apply-restore.ps1` оновлює `README.md`, `docs/sdd.md`, `docs/isd.md`, `docs/maintenance.md`, `requests.http`.

| Документ | Оновлений фрагмент |
|---|---|
| `README.md` | крок 6 «Швидкий старт»: перевірка готовності `GET /api/health` → 200 UP / 503 DEGRADED |
| `docs/sdd.md` | §2: у відповідальності `MainService` додано readiness `/api/health`; §4: новий рядок контракту `GET :9000/api/health` |
| `docs/isd.md` | §2: перевірка готовності після підняття сервісів; §6: readiness у моніторингу |
| `docs/maintenance.md` | «Журнал переглядів»: запис про перегляд після краш-тесту |
| `requests.http` | запит `GET /api/health` для QA |

Коміт: `docs(maintenance): restore documentation currency, PASS` — хеш: **[git log --oneline -1]**.

#### 2. Перевірка
```powershell
git grep -n "api/health" -- README.md docs/sdd.md docs/isd.md requests.http
```
Очікується збіг у всіх чотирьох файлах: **[ВСТАВТЕ ВИВІД]**.

#### 3. Метрики після відновлення (`metrics-after-restore.md`)

| Метрика | До краш-тесту | Після краш-тесту | Після відновлення |
|---|---|---|---|
| README.md: змін коду без оновлення | **[ВСТАВТЕ]** | **[ВСТАВТЕ]** | **[ВСТАВТЕ]** (очікується 0) |
| docs/sdd.md | **[ВСТАВТЕ]** | **[ВСТАВТЕ]** | **[ВСТАВТЕ]** (0) |
| docs/isd.md | **[ВСТАВТЕ]** | **[ВСТАВТЕ]** | **[ВСТАВТЕ]** (0) |

#### 4. Матриця аудиторій
Після PASS усі питання [матриці](audience-matrix.md) мають статус «покрито»; нових прогалин немає (ендпоінт описаний у README, SDD, ISD, `requests.http`).


## 7. Handover-пакет і Bus Factor

### Handover Package — labs3

Дата: 2026-11-22. Передає: dianahnatiuk. Приймає: умовна команда супроводу.

#### 1. Документи паспорта

| Документ | Власник | Цикл перегляду | Останній перегляд | Статус |
|---|---|---|---|---|
| `README.md` | dianahnatiuk | 90 днів | 2026-11-22 | актуальний |
| `docs/isd.md` | dianahnatiuk | 90 днів | 2026-11-22 | актуальний |
| `docs/sdd.md` | dianahnatiuk | 180 днів | 2026-11-22 | актуальний |
| `docs/architecture/adr/0001`, `0002` | dianahnatiuk | 180 днів | 2026-11-22 | accepted |
| `docs/maintenance.md` | dianahnatiuk | 90 днів | 2026-11-22 | актуальний |

Правило супроводу: зміна коду = зміна документації (див. `docs/maintenance.md`).

#### 2. Онбординг нового розробника

1. Прочитати `README.md` (призначення, швидкий старт).
2. `git clone https://github.com/dianahnatiuk/quality-engineering.git`, `git checkout lab3` (або `lab10`), відкрити `labs3` в IntelliJ IDEA (JDK 21+).
3. Скопіювати `.env.example` у `.env`, задати `PRICING_API_KEY`; виконати `mvn test`.
4. Запустити `lab2.service.ExternalService` (:9001), потім `lab2.service.MainService` (:9000); перевірити `GET http://127.0.0.1:9000/api/health` → 200.
5. Прочитати `docs/sdd.md` (структура) і `docs/architecture/adr/` (чому так) перед першою зміною.

#### 3. Декларація Bus Factor

`git shortlog -sn` показує **одного автора** на весь репозиторій, тож Bus Factor = 1 для кожного компонента.

| Компонент | Хто розуміє | Документація | Ризик | План усунення |
|---|---|---|---|---|
| `lab2` (MainService, ResilientPricingClient, ExternalService) | 1 | SDD, ADR-0002; окремої `docs/lab2` немає | високий | парне володіння; розділ про fault injection у README/ISD |
| `lab4` (згода, анонімізація, PII) | 1 | **немає** (темна зона, 0 комітів у `docs/lab4`) | високий | написати SDD-розділ і тести-приклади; код-рев'ю другою особою |
| `lab8` (checkout, порти, report) | 1 | SDD, `docs/lab8/REPORT.md` (архів) | середній | перенести архітектуру з архівного звіту в SDD |
| `lab9` (FinancialSimulator) | 1 | `LAB9-README.md` | середній | парний запуск симулятора, залежить від SonarCloud |
| CI (`hotspots.yml`), hook Gitleaks | 1 | ISD §5 | середній | другий мейнтейнер у репозиторії, запис про секрети (`PRICING_API_KEY`, `SONAR_PROJECT_KEY`) |

#### 4. Вердикт «Always Ready to Handover»

**Умовно.** Документація актуальна, має власника і цикл перегляду, а краш-тест показав, що розрив усувається (FAIL → PASS). Але знання зосереджені в одній людині, а `lab4` не має документації. Статус «так» буде після: (1) другого учасника репозиторію, (2) документації `lab4`, (3) переліку тестів у README.


## 8. Лог валідації ШІ-Техліда

### Лог валідації ШІ-Техліда: протокол проходження краш-тесту

> Інструкції ШІ-Техліда в тексті лабораторної немає. Цей документ побудований за кроками FAIL → PASS з Завдання 3. Якщо викладач дав окрему інструкцію, перенесіть її кроки в таблицю.

Інструкція (вставте текст): **[ВСТАВТЕ ТЕКСТ ІНСТРУКЦІЇ]**

| № | Крок | Команда / дія | Очікуваний результат | Фактичний результат | Статус |
|---|---|---|---|---|---|
| 1 | Паспорт закомічений | `git log --oneline -1` | `docs(architecture): deliver design and infrastructure passport` | **[ВСТАВТЕ]** | ☐ |
| 2 | Базові метрики | `audit-metrics.ps1` → `metrics-before-crash.md` | змін коду без оновлення = 0 для паспорта | **[ВСТАВТЕ]** | ☐ |
| 3 | Контрольована зміна | `apply-crash.ps1`, `mvn test` | тести проходять, новий ендпоінт є | **[ВСТАВТЕ]** | ☐ |
| 4 | Коміт FAIL | `git commit -m "docs(audit): simulate documentation decay, FAIL"` | у коміті лише `MainService.java` | **[ВСТАВТЕ]** | ☐ |
| 5 | Докази дрейфу | `git grep -n "api/health" -- README.md docs` | порожньо | **[ВСТАВТЕ]** | ☐ |
| 6 | Метрики після краш-тесту | `metrics-after-crash.md` | показник 1 (було 0) | **[ВСТАВТЕ]** | ☐ |
| 7 | Відновлення | `apply-restore.ps1` | оновлено 5 файлів | **[ВСТАВТЕ]** | ☐ |
| 8 | Перевірка PASS | `git grep -n "api/health" -- README.md docs/sdd.md docs/isd.md requests.http` | збіги в 4 файлах | **[ВСТАВТЕ]** | ☐ |
| 9 | Коміт PASS | `git commit -m "docs(maintenance): restore documentation currency, PASS"` | метрики після відновлення = 0 | **[ВСТАВТЕ]** | ☐ |

Вердикт: **[PASS / FAIL — заповніть після виконання]**.
