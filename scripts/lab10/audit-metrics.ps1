# Lab10 Task 1: documentation decay metrics. Run from the repo root (PowerShell).
$out = 'docs/lab10/metrics-log.md'
New-Item -ItemType Directory -Force docs/lab10 | Out-Null
$today = (Get-Date).Date
$codePaths = @('src','tools')
$files = git ls-files | Where-Object {
    $_ -match '\.md$|(^|/)pom\.xml$|\.env\.example$|\.gitleaks\.toml$|requests\.http$|pre-commit$|\.github/workflows/|(^|/)\.gitignore$' -and
            $_ -notmatch '^scripts/lab8/stages/' }
$rows = foreach ($f in $files) {
    $hash = git log -1 --format=%h -- $f
    $date = git log -1 --format=%cs -- $f
    if (-not $hash) { continue }
    $age   = ($today - [datetime]::Parse($date)).Days
    $n     = (git log --oneline -- $f | Measure-Object -Line).Lines
    $drift = (git log --oneline "${hash}..HEAD" -- $codePaths | Measure-Object -Line).Lines
    $leaf  = Split-Path $f -Leaf
    $refs  = (git grep -l -F $leaf -- . ":(exclude)$f" 2>$null | Measure-Object -Line).Lines
    "| $f | $date | $age | $n | $drift | $refs |"
}
$mods = foreach ($m in 'lab2','lab4','lab8','lab9') {
    $c = (git log --oneline -- "src/main/java/$m" | Measure-Object -Line).Lines
    $d = (git log --oneline -- "docs/$m" | Measure-Object -Line).Lines
    $a = (git shortlog -sn HEAD -- "src/main/java/$m" | Measure-Object -Line).Lines
    "| $m | $c | $d | $a |"
}
$gen = (git ls-files build target | Measure-Object -Line).Lines
$md = @('# Metrics log (Lab10, Task 1)', '',
"Generated: $(Get-Date -Format s); branch: $(git branch --show-current); HEAD: $(git rev-parse --short HEAD)", '',
'## Commands',
'- Last Updated Age: `git log -1 --format=%cs -- <file>`',
'- Doc commits: `git log --oneline -- <file>`',
'- Code commits since last doc update: `git log --oneline <hash>..HEAD -- src tools`',
'- Access Evidence (proxy): `git grep -l -F <file name>` (inbound references from other tracked files)',
'- Per module: `git log --oneline -- src/main/java/<lab>` and `docs/<lab>`; authors: `git shortlog -sn HEAD -- <path>`', '',
'## Per-document',
'| File | Last commit | Age (days) | Doc commits | Code commits since last doc commit | Inbound refs |',
'|---|---|---|---|---|---|') + $rows + @('', '## Per-module',
'| Module | Code commits | Doc commits (docs/<lab>) | Authors |', '|---|---|---|---|') + $mods + @('',
"Tracked generated files under build/ and target/: $gen")
$md | Out-File $out -Encoding utf8
Get-Content $out