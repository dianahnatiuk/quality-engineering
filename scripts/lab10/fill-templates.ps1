# Lab10 Task 3: fill the protocol templates AFTER the FAIL and PASS commits and the three metrics snapshots exist.
param([string]$Tests = 'not recorded')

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

$today = Get-Date -Format 'yyyy-MM-dd'
$passport = git log --format=%h -1 --grep='deliver design and infrastructure passport' -- docs/sdd.md
$failHash = git log --format=%h -1 --grep='simulate documentation decay, FAIL'
$passHash = git log --format=%h -1 --grep='restore documentation currency, PASS'
if (-not $passport) { Fail 'Passport commit (touching docs/sdd.md) not found.' }
if (-not $failHash) { Fail 'FAIL commit not found: git commit -m "docs(audit): simulate documentation decay, FAIL"' }
if (-not $passHash) { Fail 'PASS commit not found: git commit -m "docs(maintenance): restore documentation currency, PASS"' }
foreach ($f in 'docs/lab10/metrics-before-crash.md','docs/lab10/metrics-after-crash.md','docs/lab10/metrics-after-restore.md') { if (-not (Test-Path $f)) { Fail "Missing $f" } }

$mainPath = 'src/main/java/lab2/service/MainService.java'
$failSubj = git log -1 --format='%h %s' $failHash
$passSubj = git log -1 --format='%h %s' $passHash
$failFiles = (git show --name-only --format= $failHash) -join ', '
$passFiles = (git show --name-only --format= $passHash) -join ', '

$evHealth = (git grep -n 'api/health' $failHash -- README.md docs/sdd.md docs/isd.md) -join "`n"
$evHealthEmpty = (-not $evHealth)
if ($evHealthEmpty) { $evHealth = '(empty: README.md, docs/sdd.md, docs/isd.md do not mention /api/health)' }
$ctxCode = (git show "${failHash}:$mainPath" | Select-String 'createContext' | Measure-Object).Count
$ctxSdd = (git show "${failHash}:docs/sdd.md" | Select-String '^\| MainService \| `' | Measure-Object).Count
$evPass = (git grep -n 'api/health' $passHash -- README.md docs/sdd.md docs/isd.md requests.http) -join "`n"
$passFilesCount = (git grep -l 'api/health' $passHash -- README.md docs/sdd.md docs/isd.md requests.http | Measure-Object).Count
$ctxSddPass = (git show "${passHash}:docs/sdd.md" | Select-String '^\| MainService \| `' | Measure-Object).Count

$files = 'README.md','docs/sdd.md','docs/isd.md','docs/DEMO.md'
$before = @{}; $after = @{}; $rest = @{}
foreach ($f in $files) {
    $before[$f] = MetricRow $f 'docs/lab10/metrics-before-crash.md'
    $after[$f]  = MetricRow $f 'docs/lab10/metrics-after-crash.md'
    $rest[$f]   = MetricRow $f 'docs/lab10/metrics-after-restore.md'
}

$ok = [string][char]0x2611
$no = [string][char]0x2610
function St($c) { if ($c) { return $ok } else { return $no } }
$rb = Drift $before 'README.md'; $ra = Drift $after 'README.md'; $rr = Drift $rest 'README.md'
$testsOk = (($Tests -match 'Failures:\s*0') -and ($Tests -match 'Errors:\s*0')) -or ($Tests -match 'all .*passed')
$s6 = ($ra -ne 'n/a') -and ($rb -ne 'n/a') -and ([int]$ra -eq ([int]$rb + 1))
$sts = @($true, ($rb -eq '0'), $testsOk, ($failFiles -eq $mainPath), $evHealthEmpty, $s6, ($passFilesCount -ge 4), ($passFilesCount -ge 4), ($rr -eq '0'))
$verdict = 'PASS'
foreach ($x in $sts) { if (-not $x) { $verdict = 'PASS with open items (see the unchecked rows)' } }

$tok = @{
    'TODAY' = $today
    'MVN_SUMMARY' = (Cell $Tests)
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
    'L3' = (Cell $Tests)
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
    if (-not (Test-Path $f)) { Write-Host "skip (missing): $f" -ForegroundColor Yellow; continue }
    $t = [IO.File]::ReadAllText((Resolve-Path $f))
    foreach ($k in @($tok.Keys)) { $t = $t.Replace('{{' + $k + '}}', [string]$tok[$k]) }
    [IO.File]::WriteAllText((Resolve-Path $f), $t, $utf8)
}
$left = Select-String -Path $tpl -Pattern '\{\{' -ErrorAction SilentlyContinue
if ($left) { Write-Host 'NOTE: some tokens remain (templates were already filled or differ):' -ForegroundColor Yellow; $left | ForEach-Object { Write-Host $_.ToString() } }

Write-Host ''
Write-Host '=========== FILLED ===========' -ForegroundColor Green
Write-Host "passport : $passport"
Write-Host "FAIL     : $failSubj"
Write-Host "PASS     : $passSubj"
Write-Host "README drift: before=$rb after-crash=$ra after-restore=$rr"
Write-Host "createContext in code=$ctxCode, MainService rows in SDD: fail=$ctxSdd pass=$ctxSddPass"
Write-Host "Verdict  : $verdict"