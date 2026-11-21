@echo off
rem Використання: set SONAR_PROJECT_KEY=org_project  &&  scripts\lab9\fetch-report.cmd
if "%SONAR_PROJECT_KEY%"=="" (
  echo [ERR] Задайте SONAR_PROJECT_KEY, наприклад: set SONAR_PROJECT_KEY=org_project
  exit /b 1
)
if not exist docs\lab9 mkdir docs\lab9
curl.exe -s "https://sonarcloud.io/api/measures/component?component=%SONAR_PROJECT_KEY%&metricKeys=sqale_index,ncloc,sqale_rating" -o docs\lab9\report.json
echo [OK] docs\lab9\report.json
type docs\lab9\report.json