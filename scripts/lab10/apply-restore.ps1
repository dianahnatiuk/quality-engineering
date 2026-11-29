# Lab10 Task 3 (PASS): restore documentation currency after adding GET /api/health.
$utf8 = New-Object Text.UTF8Encoding $false
function Edit($path, $from, $to) {
  $t = [IO.File]::ReadAllText((Resolve-Path $path))
  if (-not $t.Contains($from)) { throw "anchor not found in ${path}: $from" }
  [IO.File]::WriteAllText((Resolve-Path $path), $t.Replace($from, $to), $utf8)
}

# README: behaviour visible to newcomer/business
Edit 'README.md' '5. `GET http://127.0.0.1:9000/api/order/42` (або `requests.http`).' ('5. `GET http://127.0.0.1:9000/api/order/42` (або `requests.http`).' + "`n" + '6. Перевірка готовності: `GET http://127.0.0.1:9000/api/health` повертає 200 `{"status":"UP","pricing":"UP"}`, а якщо Pricing Service (:9001) не запущено — 503 `{"status":"DEGRADED","pricing":"DOWN"}`.')

# SDD: component + contract
Edit 'docs/sdd.md' 'Критичний ендпоінт `GET /api/order/{id}`; перемикач resilience `POST /control`' 'Критичний ендпоінт `GET /api/order/{id}`; перемикач resilience `POST /control`; readiness `GET /api/health` (перевіряє `ExternalService`)'
$t = [IO.File]::ReadAllText((Resolve-Path 'docs/sdd.md'))
$row = '| MainService | `GET :9000/api/health` | 200 `{"status":"UP","pricing":"UP"}`; 503 `{"status":"DEGRADED","pricing":"DOWN"}`, якщо `GET :9001/control` недоступний (тайм-аут 300 мс) |'
$t = [regex]::Replace($t, '(?m)^(\| MainService \| `POST :9000/control`[^\r\n]*)', ('$1' + "`n" + $row))
[IO.File]::WriteAllText((Resolve-Path 'docs/sdd.md'), $t, $utf8)

# ISD: start order check + monitoring
Edit 'docs/isd.md' '3) клієнти.' '3) клієнти. Перевірка готовності після старту: `GET :9000/api/health` має повернути 200 (`pricing: UP`); 503 означає, що `ExternalService` не піднято.'
Edit 'docs/isd.md' 'звіт hotspots як CI-артефакт |' 'звіт hotspots як CI-артефакт; readiness `GET :9000/api/health` (200 UP / 503 DEGRADED) |'

# Maintenance: review log
Add-Content -Encoding UTF8 'docs/maintenance.md' "`n## Журнал переглядів`n- 2026-11-22: регламент створено.`n- 2026-11-22: після краш-тесту (новий `GET /api/health`) оновлено README, SDD, ISD; дата перегляду підтверджена."

# requests.http: new request for QA
Add-Content -Encoding UTF8 'requests.http' "`n###`nGET http://127.0.0.1:9000/api/health`n"
git diff --stat
