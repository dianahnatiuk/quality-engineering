# Лог валідації ШІ-Техліда: протокол проходження краш-тесту

Інструкція ШІ-Техліда: протокол побудовано за кроками Завдання 3 (FAIL → PASS).

| № | Крок | Команда / дія | Очікуваний результат | Фактичний результат | Статус |
|---|---|---|---|---|---|
| 1 | Паспорт закомічений | `git log --oneline -1` | `docs(architecture): deliver design and infrastructure passport` | коміт `699c444` (запушено в `origin/lab10`) | ☑ |
| 2 | Базові метрики | `audit-metrics.ps1` → `metrics-before-crash.md` | змін коду без оновлення = 0 для паспорта | README.md = 0, docs/sdd.md = 0, docs/isd.md = 0 (стан коміту `699c444`) | ☑ |
| 3 | Контрольована зміна | `apply-crash.ps1`, `mvn test` | тести проходять, новий ендпоінт є | зміна застосована (+23 рядки в `MainService.java`); 46 тестів: 45 пройшли, 1 впав — `LoadTestCharacterizationTest` (p95 = 299 мс при порозі 250 мс); той самий збій був і на базовій лінії до зміни, тож він не пов'язаний із `/api/health` | ☐ |
| 4 | Коміт FAIL | `git commit -m "docs(audit): simulate documentation decay, FAIL"` | у коміті лише `MainService.java` | коміт `1710796`: 1 файл, 23 додавання, лише `src/main/java/lab2/service/MainService.java` | ☑ |
| 5 | Докази дрейфу | `git grep -n "api/health" -- README.md docs` | порожньо | на коміті `1710796` вивід порожній для README.md, docs/sdd.md, docs/isd.md; `createContext` у коді = 3, рядків контрактів `MainService` у SDD = 2 | ☑ |
| 6 | Метрики після краш-тесту | `metrics-after-crash.md` | показник 1 (було 0) | README.md 0 → 1, docs/sdd.md 0 → 1, docs/isd.md 0 → 1; для порівняння docs/sca/TRIAGE.md 15 → 16 | ☑ |
| 7 | Відновлення | `apply-restore.ps1` | оновлено 5 файлів | змінено README.md, docs/sdd.md, docs/isd.md, docs/maintenance.md, requests.http (13 додавань, 3 видалення) | ☑ |
| 8 | Перевірка PASS | `git grep -n "api/health" -- README.md docs/sdd.md docs/isd.md requests.http` | збіги в 4 файлах | `api/health` присутній у README.md, docs/sdd.md, docs/isd.md, requests.http (4 з 4); рядків контрактів `MainService` у SDD: 2 → 3 | ☑ |
| 9 | Коміт PASS | `git commit -m "docs(maintenance): restore documentation currency, PASS"` | метрики після відновлення = 0 | коміт `de7d986`; README.md = 0, docs/sdd.md = 0, docs/isd.md = 0 | ☑ |

Вердикт: **PASS з одним відкритим пунктом.** Кроки 1, 2, 4–9 виконані (☑); крок 3 позначено ☐, бо один із 46 тестів падає через нестабільну перевірку затримки, яка не залежить від змін у документації чи ендпоінті.

Примітка про історію: коміти спершу створено в зворотному порядку (PASS перед FAIL), тому до пушу їх переставлено через `cherry-pick`: FAIL `1ca84e3` → `1710796`, PASS `78a0e46` → `de7d986`. 