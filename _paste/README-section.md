## Документація

База знань: https://dianahnatiuk.github.io/quality-engineering/ (MkDocs Material, публікація з `main` через GitHub Actions).

| Рівень | Де |
|---|---|
| Developer Docs | `docs/developer/` ([CONTRIBUTING](docs/developer/CONTRIBUTING.md)) |
| API Docs | `docs/api/openapi.yaml` |
| Architecture Docs | `docs/architecture/` (SDD, ISD, ADR) |

Локальний перегляд: `pip install -r requirements.txt` і `mkdocs serve`.

### Definition of Done для документації

| Що перевіряємо | Інструмент |
|---|---|
| Контракти | Spectral (`spectral lint docs/api/openapi.yaml`) |
| Розмітка | markdownlint (`npx markdownlint-cli2`) |
| Посилання | `mkdocs build --strict` |
| Актуальність | `review_date` у front matter (`java tools/ReviewDateAudit.java docs`) |
