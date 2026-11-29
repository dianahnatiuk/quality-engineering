# Протокол краш-тесту «Documentation Decay» (FAIL)

## 1. Мета
Довести, що зміна поведінки без оновлення документації створює дрейф для кожної аудиторії паспорта.

## 2. Контрольована зміна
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

## 3. Коміт FAIL
`docs(audit): simulate documentation decay, FAIL` — хеш: **[git log --oneline -1]**. Коміт містить лише код, жодної документації.

## 4. Доказ дрейфу за аудиторіями

| Аудиторія | Документ | Що каже документ | Що робить система | Доказ (команда) |
|---|---|---|---|---|
| Новачок, бізнес | `README.md` | після кроків 1–5 система працює; про перевірку готовності і стан DEGRADED не сказано | при недоступному Pricing Service `/api/health` повертає 503 | `git grep -n "api/health" -- README.md` → порожньо |
| Розробники, QA | `docs/sdd.md` §2, §4 | `MainService` має 2 ендпоінти (`/api/order/{id}`, `/control`) | у коді 3 контексти, додано `/api/health` з залежністю від `:9001/control` | `git grep -n "createContext" src/main/java/lab2/service/MainService.java` (3) проти SDD §4 (2); `git grep -n "api/health" -- docs/sdd.md` → порожньо |
| DevOps | `docs/isd.md` §2, §6 | порядок підняття `ExternalService` → `MainService`; моніторинг — логи Log4j | з'явилась перевірка готовності, що залежить від порядку підняття; моніторингу через health у ISD немає | `git grep -n "api/health" -- docs/isd.md` → порожньо |

Застереження: порядок підняття сервісів не змінювався, дрейф стосується відсутності опису readiness і нового контракту, а не помилкового порядку.

## 5. Метрики до і після краш-тесту

| Метрика | До (`metrics-before-crash.md`) | Після (`metrics-after-crash.md`) |
|---|---|---|
| README.md: змін коду без оновлення | **[ВСТАВТЕ]** (очікується 0) | **[ВСТАВТЕ]** (очікується 1) |
| docs/sdd.md: те саме | **[ВСТАВТЕ]** | **[ВСТАВТЕ]** |
| docs/isd.md: те саме | **[ВСТАВТЕ]** | **[ВСТАВТЕ]** |
| docs/DEMO.md (для порівняння) | **[ВСТАВТЕ]** (очікується 15) | **[ВСТАВТЕ]** (очікується 16) |
| Last Updated Age паспорта | 0 днів | 0 днів (вік не змінюється — метрика сліпа до зміни) |

Висновок: показник зростає з 0 до 1, поріг структурного дрейфу (>20) не досягнуто. Decay доводиться прямими розбіжностями в п. 4; метрики підтверджують напрямок, але не масштаб.
