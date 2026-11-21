# Lab 9 — SQALE, Software Economics, FPA & UCP

Фінансова модель технічного боргу (SonarCloud → Java-симулятор) та функціональне оцінювання модуля.

## Структура

| Шлях | Призначення |
|---|---|
| `src/main/java/lab9/FinancialSimulator.java` | Симулятор: TDD, Principal, Cost of Delay, NPV, Quality Gate |
| `scripts/lab9/fetch-report.cmd` / `.sh` | Завантаження метрик із SonarCloud у `docs/lab9/report.json` |
| `scripts/lab9/run-simulator.cmd` / `.sh` | Запуск симулятора з параметрами за замовчуванням |
| `docs/lab9/report.json` | Сира JSON-відповідь SonarCloud |
| `docs/lab9/FINANCIAL_LEDGER.md` | Згенерований Financial Quality Ledger |
| `docs/lab9/REPORT.md` | Звіт з лабораторної |
| `docs/lab9/screenshots/` | Скріншоти до звіту |

## Запуск (з кореня проєкту)

```bash
# 1. Метрики SonarCloud
set SONAR_PROJECT_KEY=org_project          # Windows (bash: export ...)
scripts\lab9\fetch-report.cmd

# 2. Симулятор
scripts\lab9\run-simulator.cmd
```

Параметри моделі (змінні оточення, значення за замовчуванням):

| Змінна | За замовч. | Зміст |
|---|---|---|
| `HOURLY_RATE` | 40 | Ставка інженера, $/год |
| `OVERLOAD_COEFF` | 1.3 | Коефіцієнт накладних витрат |
| `DISCOUNT_RATE` | 0.01 | Місячна ставка дисконтування |

## Формули

- `TDD = (sqale_index/60) / (ncloc*0.5) * 100%`
- `Principal = sqale_index/60 * HOURLY_RATE * OVERLOAD_COEFF`
- `CostOfDelay = ncloc/100 * HOURLY_RATE` (на місяць)
- `NPV(6) = Σ CoD/(1+r)^t − Principal`, Quality Gate: PASS, якщо NPV(6) > 0

Потрібна Java 11+ (запуск source-launcher, окрема компіляція не потрібна).