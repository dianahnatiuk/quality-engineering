# ЛР№10, Завдання 1 — Інвентаризаційний аудит документації

Аудитор: dianahnatiuk. Дата аудиту: 2026-11-22. Гілка: `lab10` (від `lab3`). Метрики: [metrics-log.md](metrics-log.md) (скрипт `scripts/lab10/audit-metrics.ps1`).

## 1. Інвентаризаційний реєстр

Тип: **П** — продукт («жива»), **Пр** — процес (історичний запис). Категорія: Т — технічна, А — архітектурна, Е — експлуатаційна.
Аудиторії: Н — новачок/розробник, QA, DevOps, Біз.

| # | Документ | Розташування | Тип | Кат. | Аудиторія | Власник | Потреби, що НЕ покриті |
|---|---|---|---|---|---|---|---|
| 1 | README.md (до ЛР№10) | `README.md` | П | Е | Н | dianahnatiuk | Біз (призначення), DevOps (CI, відкат), QA; немає lab4/8/9 |
| 2 | LAB8-README.md | корінь | Пр | Е | Н | dianahnatiuk | Біз, QA, DevOps |
| 3 | LAB9-README.md | корінь | П | Т/Е | Н, Біз | dianahnatiuk | DevOps (відкат), QA |
| 4 | DEMO.md | `docs/DEMO.md` | Пр | Е | Н, QA | dianahnatiuk | DevOps, Біз |
| 5 | REPORT.md (ЛР№3) | `docs/REPORT.md` | Пр | Т | Н | dianahnatiuk | Біз, DevOps |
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

## 2. Лог метрик актуальності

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

## 3. Діагноз антипатернів

### Documentation Decay (документ описує неіснуючу систему)

| # | Документ | Докази розбіжності |
|---|---|---|
| D1 | README.md (до ЛР№10) | Таблиця тегів: `refactor-before`, `sca-after`…; реальні теги (`git tag`): `lab3-refactor-before`, `lab3-sca-after`…. Описує тільки `lab2`, хоча є lab4/8/9; «Структура» не містить `lab8`, `lab9`; «`src/test/java/lab2`» — тести є ще в lab4, lab5, lab8; є особиста примітка «у вас вже є JDK 23». |
| D2 | docs/DEMO.md | `git checkout main` — на GitHub `main` має іншу історію (без спільного предка з `lab3`), робоча гілка — `lab3`. `git checkout refactor-before` не спрацює: тег називається `lab3-refactor-before`. Версія Log4j `2.24.3` — звірити з `pom.xml`. |
| D3 | LAB9-README.md | Посилається на `docs/lab9/REPORT.md`, у репозиторії `docs/lab9/Report.md` (на Linux/CI — зламане посилання); `docs/lab9/screenshots/` у `git ls-files` відсутня. |
| D4 | Javadoc `ResilientPricingClient` | Клас-коментар каже «Рефакторинг для ЛР№6: Lookup Table», але клас реалізує Retry/Fallback на Value Objects (ЛР№7); поведінка в Javadoc не описана. |
| D5 | LAB8-README.md | Інструкція «розпакуй архів у корінь» і «створи 6 комітів» — одноразова дія, уже виконана (коміти `c5c8bc9…975fd04`); «Java 17+» суперечить README (Java 21). |
| D6 | docs/sca/TRIAGE.md, pom.xml | Звірити версію Log4j з фактичною в `pom.xml` (на GitHub `main` є коміт «bump log4j to 2.26.1»; у `lab3` його немає). |

### Dead Documentation (існує, але без споживача)

| # | Артефакт | Обґрунтування |
|---|---|---|
| X1 | `scripts/lab8/stages/01…06` | Копії коду й метрик; історія вже в комітах ЛР№8. `git grep` показав посилання лише з `LAB8-README.md` і `scripts/lab8/make-lab8-commits.sh` — одноразового інструмента, що створював ці коміти. Разом зі `stages/` мертвими стають `make-lab8-commits.sh` і `after-stage.sh`. |
| X2 | `build/lab5/reliability/**`, `raw_*.txt` | Згенеровані вихідні дані, вивід збірки; **підтверджено**: `git ls-files build` показує 20 відстежуваних файлів, `git check-ignore` порожній (`build/` не ігнорувався). Згенеровані `scripts/lab5/reliability.sh`; на них посилаються лише історичні звіти `docs/REPORT.md`, `docs/lab5/reliability-results.md`, `docs/lab7/churn.txt` — дані відтворюються скриптом. Прибрати з Git (`git rm -r --cached build`), додати `build/` у `.gitignore`. |
| X3 | корінь `report.json`, `sonar-ck-fixed.ps1` | Дублікати `docs/lab9/report.json` і `scripts/lab8/sonar-ck.ps1`. |
| X4 | `docs/lab7/hotspots.*`, `churn.txt`, `complexity.csv` | Сирі дампи; CI (`hotspots.yml`) щоразу створює їх як артефакт. Окремо `docs/lab8/sonar/*.json`: `git grep` показав посилання з `docs/lab8/REPORT.md`, а відтворити їх можна лише з живим SonarQube (`scripts/lab8/sonar-ck.*`) — **переглянуто вердикт: залишити як deprecated**, а не видаляти. |
| X5 | Корінь `main` на GitHub | Немає README, історія відокремлена; новачок бачить «Add a README». |

Підтвердження «без споживача»: для X1 і X2 перевірте `git grep -l "scripts/lab8/stages"` та `git grep -l "build/lab5"` (очікується: лише `LAB8-README.md` і звіти), плюс ваше свідчення (питання колег, чат, задачі за останній місяць). **Заповніть:** [ ] хто звертався до документів за 30 днів: ______ . Єдиний автор і єдиний споживач у репозиторії — ви, тож «споживач» = згадка в звіті/захисті.

## 4. Матриця вердиктів

Вердикти: **оновити** (включно з «планово за регламентом»), **видалити**, **deprecated** (залишити як архівний запис із позначкою «не підтримується»).

| # | Артефакт | Діагноз | Вердикт | Дія |
|---|---|---|---|---|
| 1 | README.md | Decay D1 | **оновити** | переписано в Завданні 2 (`README.md`) |
| 2 | LAB8-README.md | Decay D5 | **deprecated** | банер «архів ЛР№8», не підтримується |
| 3 | LAB9-README.md | Decay D3 | **оновити** | виправити `REPORT.md` → `Report.md`, прибрати `screenshots/` |
| 4 | docs/DEMO.md | Decay D2 | **оновити** | `main` → `lab3`; теги з префіксом `lab3-` |
| 5 | docs/REPORT.md | історичний запис | **deprecated** | банер «архів ЛР№3» |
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

## 5. Як застосувати (PowerShell)
```powershell
git checkout -b lab10
git rm -r --cached build            # X2, якщо build/ відстежується
git rm -r scripts/lab8/stages report.json sonar-ck-fixed.ps1
git rm scripts/lab8/make-lab8-commits.sh scripts/lab8/after-stage.sh   # мертві разом зі stages/
# (видалення зроблено у кроці 2 лабораторної: «Матриця вердиктів» -> дії)
git commit -m "docs(audit): apply Task 1 verdicts (remove dead, mark deprecated)"
```
Для deprecated додайте першим рядком документа: `> **DEPRECATED (2026-11-22):** архівний запис ЛР№N, не підтримується.`