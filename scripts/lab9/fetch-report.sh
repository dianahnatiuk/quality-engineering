#!/usr/bin/env bash
# Використання: SONAR_PROJECT_KEY=org_project ./scripts/lab9/fetch-report.sh
: "${SONAR_PROJECT_KEY:?Задайте SONAR_PROJECT_KEY, наприклад org_project}"
mkdir -p docs/lab9
curl -s "https://sonarcloud.io/api/measures/component?component=${SONAR_PROJECT_KEY}&metricKeys=sqale_index,ncloc,sqale_rating" -o docs/lab9/report.json
echo "[OK] docs/lab9/report.json"; cat docs/lab9/report.json
