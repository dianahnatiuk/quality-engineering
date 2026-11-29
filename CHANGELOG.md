# Changelog

Формат: [Keep a Changelog](https://keepachangelog.com/uk/1.1.0/). Версії документації позначаються тегами `docs-vX.Y`.

## [Unreleased]

## [docs-v1.0] - 2026-11-27

### Added

- Чотирирівнева піраміда документації (README, Developer, API, Architecture) та сайт MkDocs Material.
- Front matter-паспорти (owner, status, review_date) і `.github/CODEOWNERS`.
- ADR-0003 (Documentation as Code) та ADR-0004 (API-first, OpenAPI).
- OpenAPI-контракт `docs/api/openapi.yaml` і лінтинг Spectral.
- CI-конвеєр документації: markdownlint, Spectral, аудит `review_date`, `mkdocs build --strict`, GitHub Pages.

### Changed

- SDD, ISD, ADR, testing, maintenance, handover перенесено з `docs/lab10/` у нову структуру.
