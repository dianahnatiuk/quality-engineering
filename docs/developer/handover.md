---
owner: dianahnatiuk
status: published
review_date: 2027-02-20
tags: [ops]
---

# Handover Package — labs3

Дата: 2026-11-21. Передає: dianahnatiuk. Приймає: умовна команда супроводу.

## 1. Документи паспорта

| Документ | Власник | Цикл перегляду | Останній перегляд | Статус |
|---|---|---|---|---|
| `README.md` | dianahnatiuk | 90 днів | 2026-11-22 | актуальний |
| `docs/architecture/isd.md` | dianahnatiuk | 90 днів | 2026-11-22 | актуальний |
| `docs/architecture/sdd.md` | dianahnatiuk | 180 днів | 2026-11-22 | актуальний |
| `docs/architecture/adr/0001`, `0002` | dianahnatiuk | 180 днів | 2026-11-22 | accepted |
| `docs/developer/maintenance.md` | dianahnatiuk | 90 днів | 2026-11-22 | актуальний |

Правило супроводу: зміна коду = зміна документації (див. `docs/developer/maintenance.md`).

## 2. Онбординг нового розробника

1. Прочитати `README.md` (призначення, швидкий старт).
2. `git clone https://github.com/dianahnatiuk/quality-engineering.git`, `git checkout lab3` (або `lab10`), відкрити `labs3` в IntelliJ IDEA (JDK 21+).
3. Скопіювати `.env.example` у `.env`, задати `PRICING_API_KEY`; виконати `mvn test`.
4. Запустити `lab2.service.ExternalService` (:9001), потім `lab2.service.MainService` (:9000); перевірити `GET http://127.0.0.1:9000/api/health` → 200.
5. Прочитати `docs/architecture/sdd.md` (структура) і `docs/architecture/adr/` (чому так) перед першою зміною.

## 3. Декларація Bus Factor

`git shortlog -sn` показує **одного автора** на весь репозиторій, тож Bus Factor = 1 для кожного компонента.

| Компонент | Хто розуміє | Документація | Ризик | План усунення |
|---|---|---|---|---|
| `lab2` (MainService, ResilientPricingClient, ExternalService) | 1 | SDD, ADR-0002; окремої `docs/lab2` немає | високий | парне володіння; розділ про fault injection у README/ISD |
| `lab4` (згода, анонімізація, PII) | 1 | **немає** (темна зона, 0 комітів у `docs/lab4`) | високий | написати SDD-розділ і тести-приклади; код-рев'ю другою особою |
| `lab8` (checkout, порти, report) | 1 | SDD, `docs/lab8/REPORT.md` (архів) | середній | перенести архітектуру з архівного звіту в SDD |
| `lab9` (FinancialSimulator) | 1 | `LAB9-README.md` | середній | парний запуск симулятора, залежить від SonarCloud |
| CI (`hotspots.yml`), hook Gitleaks | 1 | ISD §5 | середній | другий мейнтейнер у репозиторії, запис про секрети (`PRICING_API_KEY`,

## Див. також

- [SDD](../architecture/sdd.md)
- [ISD](../architecture/isd.md)
- [ADR-0001](../architecture/adr/0001-java-jdk-http-stack.md)
- [Регламент підтримки](maintenance.md)
- [CONTRIBUTING](CONTRIBUTING.md)
