# LR11: git mv documents from docs/lab10 into the documentation pyramid.
# Run from the project root:  powershell -ExecutionPolicy Bypass -File scripts\lab11\move-docs.ps1
$ErrorActionPreference = "Stop"
New-Item -ItemType Directory -Force docs\developer, docs\api, docs\architecture\adr | Out-Null

$map = [ordered]@{
  "docs\lab10\sdd.md"             = "docs\architecture\sdd.md"
  "docs\lab10\isd.md"             = "docs\architecture\isd.md"
  "docs\lab10\audience-matrix.md" = "docs\architecture\audience-matrix.md"
  "docs\lab10\testing.md"         = "docs\developer\testing.md"
  "docs\lab10\maintenance.md"     = "docs\developer\maintenance.md"
  "docs\lab10\handover.md"        = "docs\developer\handover.md"
}
foreach ($src in $map.Keys) {
  if (Test-Path $src) { git mv $src $map[$src]; Write-Host "MOVED $src -> $($map[$src])" }
  else { Write-Host "SKIP (not found): $src" }
}
git status --short
