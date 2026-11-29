# Протокол відновлення актуальності (PASS)

## 1. Дії
Скрипт `scripts/lab10/apply-restore.ps1` оновлює `README.md`, `docs/sdd.md`, `docs/isd.md`, `docs/maintenance.md`, `requests.http`.

| Документ | Оновлений фрагмент |
|---|---|
| `README.md` | крок 6 «Швидкий старт»: перевірка готовності `GET /api/health` → 200 UP / 503 DEGRADED |
| `docs/sdd.md` | §2: у відповідальності `MainService` додано readiness `/api/health`; §4: новий рядок контракту `GET :9000/api/health` |
| `docs/isd.md` | §2: перевірка готовності після підняття сервісів; §6: readiness у моніторингу |
| `docs/maintenance.md` | «Журнал переглядів»: запис про перегляд після краш-тесту |
| `requests.http` | запит `GET /api/health` для QA |

Коміт: `docs(maintenance): restore documentation currency, PASS` — хеш: **[git log --oneline -1]**.

## 2. Перевірка
```powershell
git grep -n "api/health" -- README.md docs/sdd.md docs/isd.md requests.http
```
Очікується збіг у всіх чотирьох файлах: **[ВСТАВТЕ ВИВІД]**.

## 3. Метрики після відновлення (`metrics-after-restore.md`)

| Метрика | До краш-тесту | Після краш-тесту | Після відновлення |
|---|---|---|---|
| README.md: змін коду без оновлення | **[ВСТАВТЕ]** | **[ВСТАВТЕ]** | **[ВСТАВТЕ]** (очікується 0) |
| docs/sdd.md | **[ВСТАВТЕ]** | **[ВСТАВТЕ]** | **[ВСТАВТЕ]** (0) |
| docs/isd.md | **[ВСТАВТЕ]** | **[ВСТАВТЕ]** | **[ВСТАВТЕ]** (0) |

## 4. Матриця аудиторій
Після PASS усі питання [матриці](audience-matrix.md) мають статус «покрито»; нових прогалин немає (ендпоінт описаний у README, SDD, ISD, `requests.http`).
