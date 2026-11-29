---
owner: dianahnatiuk
status: published
review_date: 2027-02-20
tags: [architecture, api, ops]
---

# labs3: Quality Engineering

Навчальний Java 21 сервіс замовлень: `MainService` (:9000) отримує ціну від зовнішньої залежності
`ExternalService` (:9001) із захистом Retry + Fallback. База знань побудована за принципом
Documentation as Code: документи живуть у Git, проходять рев'ю й автоматичну збірку.

## Піраміда документації

| Рівень | Питання | Де |
|---|---|---|
| 1. README | Що це і як запустити? | [README на GitHub](https://github.com/dianahnatiuk/quality-engineering/blob/main/README.md) |
| 2. Developer Docs | Як приєднатися до розробки? | [CONTRIBUTING](developer/CONTRIBUTING.md), [Тести](developer/testing.md) |
| 3. API Docs | Як інтегруватися? | [Довідка API](api/index.md) |
| 4. Architecture Docs | Чому система влаштована так? | [SDD](architecture/sdd.md), [ISD](architecture/isd.md), [ADR-0001](architecture/adr/0001-java-jdk-http-stack.md) |
