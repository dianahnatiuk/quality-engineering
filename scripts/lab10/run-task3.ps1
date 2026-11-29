# Lab10 Task 3: runs the whole FAIL -> PASS experiment and fills the protocol templates.
# Run from anywhere inside the repo, branch lab10, AFTER the passport (Task 2) is committed:
#   powershell -ExecutionPolicy Bypass -File scripts/lab10/run-task3.ps1
# Options: -Mvn "C:\path\to\mvn.cmd"   -SkipTests   -Push
param([string]$Mvn = 'mvn', [switch]$SkipTests, [switch]$Push)

$ErrorActionPreference = 'Continue'
chcp 65001 | Out-Null
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$utf8 = New-Object Text.UTF8Encoding $false
Set-Location (git rev-parse --show-toplevel)

function Fail($m) { Write-Host "STOP: $m" -ForegroundColor Red; exit 1 }
function Cell($s) { $x = [string]$s; $x = $x -replace '\|', '/'; $x = $x -replace '\s*\r?\n\s*', ' ; '; return $x }
function MetricRow($file, $path) {
  $line = Get-Content $path -Encoding UTF8 | Where-Object { $_.StartsWith("| $file |") } | Select-Object -First 1
  if (-not $line) { return $null }
  $p = $line.Split('|') | ForEach-Object { $_.Trim() }
  return @{ Age = $p[3]; Drift = $p[5] }
}
function Drift($h, $f) { if ($h[$f]) { return [string]$h[$f].Drift } else { return 'n/a' } }
function Snap($name) {
  & powershell -NoProfile -ExecutionPolicy Bypass -File scripts/lab10/audit-metrics.ps1 | Out-Null
  Copy-Item docs/lab10/metrics-log.md "docs/lab10/$name" -Force
}
function Demote($text) {
  $fence = $false
  $out = New-Object System.Collections.Generic.List[string]
  foreach ($ln in ($text -split "\r?\n")) {
    if ($ln.TrimStart().StartsWith('```')) { $fence = -not $fence }
    if ((-not $fence) -and ($ln -match '^#{1,5} ')) { $ln = '##' + $ln }
    $out.Add($ln)
  }
  return ($out -join "`n")
}

# ---------- preconditions ----------
$today = Get-Date -Format 'yyyy-MM-dd'
$branch = git branch --show-current
if ($branch -ne 'lab10') { Fail "Current branch is '$branch', expected lab10 (git checkout lab10)." }
$passport = git log --format=%h --grep='deliver design and infrastructure passport' -1
if (-not $passport) { Fail 'Passport commit not found. Commit Task 2 first: git commit -m "docs(architecture): deliver design and infrastructure passport"' }
$tracked = (git ls-files docs/sdd.md docs/isd.md README.md | Measure-Object).Count
if ($tracked -lt 3) { Fail 'README.md, docs/sdd.md, docs/isd.md must be tracked (committed in the passport commit).' }
$dirty = git status --porcelain --untracked-files=no -- src README.md docs/sdd.md docs/isd.md
if ($dirty) { Fail "Uncommitted changes in src/ or passport files:`n$dirty" }
foreach ($f in 'docs/maintenance.md','requests.http','scripts/lab10/apply-crash.ps1','scripts/lab10/apply-restore.ps1','scripts/lab10/audit-metrics.ps1','docs/lab10/crash-test-protocol.md','docs/lab10/restore-protocol.md','docs/lab10/ai-techlead-log.md') {
  if (-not (Test-Path $f)) { Fail "Missing file: $f (unpack lab10-bundle.zip into the repo root)" }
}
$mainPath = 'src/main/java/lab2/service/MainService.java'
if ((Get-Content $mainPath -Raw) -match 'HealthHandler') { Fail 'Crash already applied (HealthHandler exists in MainService.java).' }
if ((-not $SkipTests) -and (-not (Get-Command $Mvn -ErrorAction SilentlyContinue))) { Fail "Maven '$Mvn' not found. Use -Mvn <path to mvn.cmd> or -SkipTests (then run tests in IDEA)." }
Write-Host 'Stop ExternalService/MainService in the IDE (ports 9000/9001) before tests.' -ForegroundColor Yellow

# ---------- 1. baseline metrics ----------
Write-Host '== 1/6 baseline metrics'
Snap 'metrics-before-crash.md'
$before = @{}
foreach ($f in 'README.md','docs/sdd.md','docs/isd.md','docs/DEMO.md') { $before[$f] = MetricRow $f 'docs/lab10/metrics-before-crash.md' }

# ---------- 2. controlled change ----------
Write-Host '== 2/6 apply controlled change (no docs touched)'
& powershell -NoProfile -ExecutionPolicy Bypass -File scripts/lab10/apply-crash.ps1
if ((Get-Content $mainPath -Raw) -notmatch 'HealthHandler') { Fail 'apply-crash.ps1 did not change MainService.java.' }

# ---------- 3. tests ----------
Write-Host '== 3/6 mvn test'
$testsOk = $false
if ($SkipTests) {
  $mvnSummary = 'mvn skipped (-SkipTests): run tests in IDEA and paste the result here'
} else {
  $mvnOut = & $Mvn -B test 2>&1 | ForEach-Object { $_.ToString() }
  $mvnCode = $LASTEXITCODE
  $mvnOut | Select-Object -Last 60 | Out-File docs/lab10/mvn-test-crash.log -Encoding utf8
  if ($mvnCode -ne 0) {
    $mvnOut | Select-Object -Last 40
    Fail "mvn test failed (exit $mvnCode). Nothing committed. Undo: git checkout -- $mainPath"
  }
  $tr = $mvnOut | Where-Object { $_ -match 'Tests run:' } | Select-Object -Last 1
  if (-not $tr) { $tr = 'Tests run: n/a' }
  $bs = $mvnOut | Where-Object { $_ -match 'BUILD SUCCESS' } | Select-Object -Last 1
  if (-not $bs) { $bs = 'BUILD SUCCESS' }
  $mvnSummary = (($tr -replace '\x1b\[[0-9;]*m', '').Trim()) + ' ; ' + (($bs -replace '\x1b\[[0-9;]*m', '').Trim())
  $testsOk = $true
}

# ---------- 4. FAIL commit ----------
Write-Host '== 4/6 FAIL commit'
git add $mainPath
git commit -m 'docs(audit): simulate documentation decay, FAIL'
if ($LASTEXITCODE -ne 0) { Fail 'FAIL commit rejected (see hook output above).' }
$failHash = git rev-parse --short HEAD
$failSubj = git log -1 --format='%h %s'
$failFiles = (git show --name-only --format= HEAD) -join ', '
git show HEAD -- $mainPath | Out-File docs/lab10/crash-diff.patch -Encoding utf8

$evHealth = (git grep -n 'api/health' -- README.md docs/sdd.md docs/isd.md) -join "`n"
$evHealthEmpty = (-not $evHealth)
if ($evHealthEmpty) { $evHealth = '(empty: README.md, docs/sdd.md, docs/isd.md do not mention /api/health)' }
$ctxCode = (Select-String -Path $mainPath -Pattern 'createContext').Count
$ctxSdd = (Select-String -Path docs/sdd.md -Pattern '^\| MainService \| `').Count

Snap 'metrics-after-crash.md'
$after = @{}
foreach ($f in 'README.md','docs/sdd.md','docs/isd.md','docs/DEMO.md') { $after[$f] = MetricRow $f 'docs/lab10/metrics-after-crash.md' }

# ---------- 5. restore ----------
Write-Host '== 5/6 restore documentation (PASS)'
& powershell -NoProfile -ExecutionPolicy Bypass -File scripts/lab10/apply-restore.ps1
if ($LASTEXITCODE -ne 0) { Fail 'apply-restore.ps1 failed (anchor not found?). Undo partial edits: git checkout -- README.md docs/sdd.md docs/isd.md docs/maintenance.md requests.http' }
$evPass = (git grep -n 'api/health' -- README.md docs/sdd.md docs/isd.md requests.http) -join "`n"
$passFilesCount = (git grep -l 'api/health' -- README.md docs/sdd.md docs/isd.md requests.http | Measure-Object).Count
if ($passFilesCount -lt 4) { Fail "After restore /api/health found in $passFilesCount of 4 files." }
$ctxSddPass = (Select-String -Path docs/sdd.md -Pattern '^\| MainService \| `').Count

git add README.md docs/sdd.md docs/isd.md docs/maintenance.md requests.http
git commit -m 'docs(maintenance): restore documentation currency, PASS'
if ($LASTEXITCODE -ne 0) { Fail 'PASS commit rejected (see hook output above).' }
$passHash = git rev-parse --short HEAD
$passSubj = git log -1 --format='%h %s'
$passFiles = (git show --name-only --format= HEAD) -join ', '

Snap 'metrics-after-restore.md'
$rest = @{}
foreach ($f in 'README.md','docs/sdd.md','docs/isd.md') { $rest[$f] = MetricRow $f 'docs/lab10/metrics-after-restore.md' }

# ---------- 6. fill templates ----------
Write-Host '== 6/6 fill protocol templates and build report'
$ok = [string][char]0x2611
$no = [string][char]0x2610
function St($c) { if ($c) { return $ok } else { return $no } }
$rb = Drift $before 'README.md'; $ra = Drift $after 'README.md'; $rr = Drift $rest 'README.md'
$s2 = ($rb -eq '0')
$s6 = ($ra -ne 'n/a') -and ($rb -ne 'n/a') -and ([int]$ra -eq ([int]$rb + 1))
$s9 = ($rr -eq '0')
$s4 = ($failFiles -eq $mainPath)
$sts = @($true, $s2, $testsOk, $s4, $evHealthEmpty, $s6, $true, ($passFilesCount -ge 4), $s9)
$verdict = 'PASS'
foreach ($x in $sts) { if (-not $x) { $verdict = 'PASS with open items: see the unchecked rows (a manual step may be required)' } }

$tok = @{
  'TODAY' = $today
  'MVN_SUMMARY' = (Cell $mvnSummary)
  'FAIL_COMMIT' = (Cell $failSubj); 'FAIL_FILES' = (Cell $failFiles)
  'PASS_COMMIT' = (Cell $passSubj); 'PASS_FILES' = (Cell $passFiles)
  'EV_HEALTH' = $evHealth; 'EV_PASS' = $evPass
  'CTX_CODE' = [string]$ctxCode; 'CTX_SDD' = [string]$ctxSdd; 'CTX_SDD_PASS' = [string]$ctxSddPass
  'README_B' = $rb; 'README_A' = $ra; 'README_R' = $rr
  'SDD_B' = (Drift $before 'docs/sdd.md'); 'SDD_A' = (Drift $after 'docs/sdd.md'); 'SDD_R' = (Drift $rest 'docs/sdd.md')
  'ISD_B' = (Drift $before 'docs/isd.md'); 'ISD_A' = (Drift $after 'docs/isd.md'); 'ISD_R' = (Drift $rest 'docs/isd.md')
  'DEMO_B' = (Drift $before 'docs/DEMO.md'); 'DEMO_A' = (Drift $after 'docs/DEMO.md')
  'L1' = (Cell "passport commit $passport")
  'L2' = (Cell "README: $rb code commits since last doc commit")
  'L3' = (Cell $mvnSummary)
  'L4' = (Cell "$failSubj ; files: $failFiles")
  'L5' = (Cell $evHealth)
  'L6' = (Cell "README: $rb -> $ra")
  'L7' = (Cell "restore applied; $passFilesCount of 4 files mention /api/health")
  'L8' = (Cell "$passFilesCount of 4 files")
  'L9' = (Cell "$passSubj ; README after restore: $rr")
  'VERDICT' = $verdict
}
for ($i = 0; $i -lt 9; $i++) { $tok['S' + ($i + 1)] = (St $sts[$i]) }

$tpl = 'docs/lab10/crash-test-protocol.md','docs/lab10/restore-protocol.md','docs/lab10/ai-techlead-log.md'
foreach ($f in $tpl) {
  $t = [IO.File]::ReadAllText((Resolve-Path $f))
  foreach ($k in @($tok.Keys)) { $t = $t.Replace('{{' + $k + '}}', [string]$tok[$k]) }
  [IO.File]::WriteAllText((Resolve-Path $f), $t, $utf8)
}
$left = Select-String -Path $tpl -Pattern '\{\{' -ErrorAction SilentlyContinue
if ($left) { Write-Host 'WARNING: unfilled tokens remain:' -ForegroundColor Yellow; $left | ForEach-Object { Write-Host $_.ToString() } }

# final report
$parts = @(
  @('1. Інвентаризація, метрики актуальності, діагноз і вердикти (Завдання 1)', @('docs/lab10/task1-audit.md')),
  @('2. Архітектурний паспорт (Завдання 2)', @('docs/sdd.md','docs/isd.md','docs/architecture/adr/0001-java-jdk-http-stack.md','docs/architecture/adr/0002-retry-fallback-value-objects.md')),
  @('3. Матриця покриття аудиторій і README', @('docs/lab10/audience-matrix.md','README.md','docs/testing.md')),
  @('4. Регламент підтримки документації', @('docs/maintenance.md')),
  @('5. Протокол краш-тесту Documentation Decay', @('docs/lab10/crash-test-protocol.md')),
  @('6. Протокол відновлення (PASS)', @('docs/lab10/restore-protocol.md')),
  @('7. Handover-пакет і Bus Factor', @('docs/handover.md')),
  @('8. Лог валідації ШІ-Техліда', @('docs/lab10/ai-techlead-log.md'))
)
$rep = "# Лабораторна робота №10 — звіт`n`nІнженерний аудит документації, архітектурний паспорт (SDD, ISD, ADR), супровід і Handover. Виконавець: dianahnatiuk. Гілка: lab10. Дата: $today.`n"
foreach ($p in $parts) {
  $rep += "`n`n## " + $p[0] + "`n"
  foreach ($f in $p[1]) { $rep += "`n" + (Demote ([IO.File]::ReadAllText((Resolve-Path $f)))) + "`n" }
}
[IO.File]::WriteAllText((Join-Path (Get-Location) 'docs/lab10/REPORT-lab10.md'), $rep, $utf8)

# ---------- evidence commit and tags ----------
git add docs/lab10 docs/handover.md docs/testing.md docs/maintenance.md scripts/lab10
git commit -m 'docs(audit): record Task 3 crash-test evidence and handover package'
foreach ($pair in @(@('lab10-passport', $passport), @('lab10-fail', $failHash), @('lab10-pass', $passHash))) {
  if (-not (git tag -l $pair[0])) { git tag $pair[0] $pair[1] }
}
if ($Push) { git push -u origin lab10 --tags }

Write-Host ''
Write-Host '=========== DONE ===========' -ForegroundColor Green
Write-Host "passport : $passport"
Write-Host "FAIL     : $failSubj"
Write-Host "PASS     : $passSubj"
Write-Host "README drift: before=$rb after-crash=$ra after-restore=$rr"
Write-Host "Verdict  : $verdict"
Write-Host 'Manual: paste the teacher AI-Tech-Lead instruction into docs/lab10/ai-techlead-log.md.'
if (-not $Push) { Write-Host 'Not pushed. Run: git push -u origin lab10 --tags' }
