> **DEPRECATED (2026-11-22):** архівний запис, не підтримується. ив. docs/lab10/task1-audit.md.

# Лабораторна робота №9

**Математичне моделювання SQALE, фінансова капіталізація технічного боргу та функціональне оцінювання розміру систем (FPA & UCP)**

**Дисципліна:** Інженерія якості та СПС
**Виконав(ла):** [ПІБ], група [___]
**Перевірив(ла):** [ПІБ викладача]
**Дата:** [__.__.2026]

> 📌 Усі місця у квадратних дужках `[...]` та позначки 📷 потрібно замінити вашими реальними даними та скріншотами.

---

## Мета роботи

Набути навичок математичного моделювання технічного боргу за стандартом SQALE, програмного видобутку метрик через REST API SonarQube Cloud, фінансової оцінки рефакторингу (Cost of Delay, NPV) та функціонального вимірювання розміру систем методами FPA (IFPUG) і UCP (Карнер) із зворотним калібруванням продуктивності команди.

---

## Структура файлів лабораторної в репозиторії

```
labs3/
├── src/main/java/lab9/FinancialSimulator.java
├── scripts/lab9/
│   ├── fetch-report.cmd | fetch-report.sh
│   └── run-simulator.cmd | run-simulator.sh
├── docs/lab9/
│   ├── report.json
│   ├── FINANCIAL_LEDGER.md
│   ├── REPORT.md
│   └── screenshots/
└── LAB9-README.md
```

---

# Завдання 1. Forensic-аудит SQALE-моделі

## 1.1. Картка об'єкта аудиту

| Параметр | Значення |
|---|---|
| Назва проєкту | [наприклад: ...] |
| Призначення | [1–2 речення: що робить система] |
| Репозиторій | [https://github.com/...] |
| Project key (SonarCloud) | [org_project] |
| Organization key | [org] |
| Мова/стек | [Java / Python / ...] |
| ncloc | [≥ 50 000] |

📷 *(зберегти як `docs/lab9/screenshots/01-sonarcloud.png`)* **[Місце для скріншоту №1: сторінка проєкту на SonarCloud Explore з видимим ключем у URL та метриками]**

## 1.2. Протокол хмарного REST-виклику

**HTTP-запит:**

```bash
curl "https://sonarcloud.io/api/measures/component?component=[PROJECT_KEY]&metricKeys=sqale_index,ncloc,sqale_rating" -o docs/lab9/report.json
```

Той самий запит автоматизовано скриптом `scripts/lab9/fetch-report.cmd` (змінна `SONAR_PROJECT_KEY`). Результат зберігається в `docs/lab9/report.json`.

**Сира JSON-відповідь (фрагмент):**

```json
```

📷 **[Місце для скріншоту №2: виконання curl/Postman з кодом відповіді 200 і тілом JSON]**

## 1.3. Математична паспортизація боргу

**Формули:**

- Борг у годинах = `sqale_index / 60`
- Борг у людино-днях = `sqale_index / 60 / 8`
- TDD = `(sqale_index / 60) / (ncloc × 0.5) × 100%`

**Підстановка:**

- sqale_index = [___] хв → [___] людино-годин → [___] людино-днів
- Час написання коду з нуля = ncloc × 0.5 = [___] × 0.5 = [___] год
- TDD = [___] / [___] × 100% = **[___] %**

## 1.4. SQALE Audit Ledger

| Масштаб (ncloc) | Борг, людино-годин | Борг, людино-днів | TDD, % | Розрахунковий рейтинг | Хмарний sqale_rating |
|---|---|---|---|---|---|
| [___] | [___] | [___] | [___] | [A/B/C] | [A/B/C] |

## 1.5. Верифікація

Шкала SQALE: A ≤ 5%, B 6–10%, C 11–20%, D 21–50%, E > 50%.

Розрахований TDD = [___]% відповідає рейтингу [__]. Хмарний сервер повернув sqale_rating = [___] ([літера]). Розбіжність: [немає / є: пояснення].

**Висновок до завдання 1:** [2–3 речення: наскільки об'єктивні хмарні розрахунки, чи збігається рейтинг, що це означає для супроводжуваності проєкту.]

---

# Завдання 2. Software Economics та Financial Quality Ledger

## 2.1. Модель

| Величина | Формула |
|---|---|
| Тіло боргу (Principal) | `sqale_index / 60 × HOURLY_RATE × OVERLOAD_COEFF` |
| Cost of Delay (на місяць) | `ncloc / 100 × HOURLY_RATE` |
| Кумулятивний NPV(t) | `Σ (k=1..t) CoD / (1 + DISCOUNT_RATE)^k − Principal` |

Параметри: HOURLY_RATE = $[35–50], OVERLOAD_COEFF = 1.3, DISCOUNT_RATE = 0.01.

Cost of Delay: за правилом задачі, за кожні 100 рядків коду компанія втрачає 1 інженерну годину на місяць на регресійні баги, тому щомісячні збитки дорівнюють вартості цих годин.

## 2.2. Вихідний код (Java)

Файл `src/main/java/lab9/FinancialSimulator.java` (пакет `lab9`). Програма читає `docs/lab9/report.json`, параметри бере зі змінних оточення, а `docs/lab9/FINANCIAL_LEDGER.md` генерує автоматично.

```java
package lab9;

import java.nio.file.*;
import java.util.*;
import java.util.regex.*;

/**
 * Лабораторна №9: SQALE-аудит + Software Economics (Cost of Delay, NPV).
 *
 * Запуск з кореня проєкту (labs3):
 *   scripts\lab9\run-simulator.cmd        (Windows)
 *   ./scripts/lab9/run-simulator.sh        (Linux/macOS/Git Bash)
 * або напряму:
 *   java src/main/java/lab9/FinancialSimulator.java [report.json] [outDir]
 *
 * За замовчуванням: вхід docs/lab9/report.json, вихід docs/lab9/FINANCIAL_LEDGER.md
 * Параметри: HOURLY_RATE, OVERLOAD_COEFF, DISCOUNT_RATE (змінні оточення).
 */
public class FinancialSimulator {

    // Витягує значення метрики з JSON SonarCloud (api/measures/component)
    static String metric(String json, String key) {
        Pattern p = Pattern.compile(
            "\"metric\"\\s*:\\s*\"" + key + "\"[^}]*?\"value\"\\s*:\\s*\"([^\"]+)\"");
        Matcher m = p.matcher(json);
        if (m.find()) return m.group(1);
        // запасний варіант: value стоїть перед metric
        p = Pattern.compile("\"value\"\\s*:\\s*\"([^\"]+)\"[^}]*?\"metric\"\\s*:\\s*\"" + key + "\"");
        m = p.matcher(json);
        if (m.find()) return m.group(1);
        throw new IllegalStateException("Метрику не знайдено в JSON: " + key);
    }

    static String projectKey(String json) {
        Matcher m = Pattern.compile("\"component\"\\s*:\\s*\\{[^}]*?\"key\"\\s*:\\s*\"([^\"]+)\"").matcher(json);
        return m.find() ? m.group(1) : "unknown";
    }

    static double env(String name, double def) {
        String v = System.getenv(name);
        return (v == null || v.isBlank()) ? def : Double.parseDouble(v);
    }

    static String letter(double tdd) {
        if (tdd <= 5) return "A";
        if (tdd <= 10) return "B";
        if (tdd <= 20) return "C";
        if (tdd <= 50) return "D";
        return "E";
    }

    public static void main(String[] args) throws Exception {
        Path in = Path.of(args.length > 0 ? args[0] : "docs/lab9/report.json");
        Path outDir = Path.of(args.length > 1 ? args[1] : "docs/lab9");
        if (!Files.exists(in)) {
            System.err.println("[ERR] Не знайдено " + in + ". Спершу виконайте scripts/lab9/fetch-report.*");
            System.exit(1);
        }
        String json = Files.readString(in);

        double hourlyRate = env("HOURLY_RATE", 40);
        double overload = env("OVERLOAD_COEFF", 1.3);
        double discount = env("DISCOUNT_RATE", 0.01);

        String key = projectKey(json);
        double sqaleIndex = Double.parseDouble(metric(json, "sqale_index")); // хвилини
        double ncloc = Double.parseDouble(metric(json, "ncloc"));
        String cloudRating = metric(json, "sqale_rating");                   // 1.0 = A ...
        String cloudLetter = switch ((int) Double.parseDouble(cloudRating)) {
            case 1 -> "A"; case 2 -> "B"; case 3 -> "C"; case 4 -> "D"; default -> "E";
        };

        // ---- Завдання 1: SQALE ----
        double debtHours = sqaleIndex / 60.0;
        double debtDays = debtHours / 8.0;
        double tdd = debtHours / (ncloc * 0.5) * 100.0;

        // ---- Завдання 2: економіка ----
        double principal = sqaleIndex / 60.0 * hourlyRate * overload;
        double costOfDelay = ncloc / 100.0 * hourlyRate;

        StringBuilder rows = new StringBuilder();
        double npv = 0;
        int payback = -1;
        for (int t = 1; t <= 6; t++) {
            double factor = 1.0 / Math.pow(1 + discount, t);
            double pv = costOfDelay * factor;
            npv += pv;
            double cumulative = npv - principal;
            if (cumulative > 0 && payback == -1) payback = t;
            rows.append(String.format(Locale.US, "| %d | %.6f | %.2f | %.2f |%n",
                t, factor, pv, cumulative));
        }
        double finalNpv = npv - principal;
        boolean pass = finalNpv > 0;

        StringBuilder md = new StringBuilder();
        md.append("# SOFTWARE ECONOMICS & FINANCIAL QUALITY LEDGER\n\n");
        md.append("## 1. Вхідні параметри аудиту (System Baseline)\n\n");
        md.append(String.format(Locale.US,
            "- Project key: `%s`%n- NCLOC: %,.0f%n- SQALE Index: %,.0f хв (%.1f людино-год, %.1f людино-днів)%n"
          + "- TDD: %.2f%% (розрахунковий рейтинг %s, хмарний рейтинг %s)%n"
          + "- HOURLY_RATE = $%.2f, OVERLOAD_COEFF = %.2f, DISCOUNT_RATE = %.4f%n%n",
            key, ncloc, sqaleIndex, debtHours, debtDays, tdd, letter(tdd), cloudLetter,
            hourlyRate, overload, discount));
        md.append("## 2. Капіталізація інвестиційних маркерів\n\n");
        md.append(String.format(Locale.US,
            "- Тіло боргу (вартість рефакторингу): **$%,.2f**%n"
          + "- Щомісячні збитки від бездіяльності (Cost of Delay): **$%,.2f**%n%n",
            principal, costOfDelay));
        md.append("## 3. Динаміка окупності (6 місяців)\n\n");
        md.append("| Місяць | Коеф. дисконтування | Дисконтований прибуток, $ | Кумулятивний NPV, $ |\n");
        md.append("|---|---|---|---|\n");
        md.append(rows).append("\n");
        md.append("## 4. Вердикт\n\n");
        md.append(payback > 0
            ? "Окупність (Payback Period) настане на **" + payback + "-му місяці**.\n\n"
            : "Окупність на дистанції 6 місяців **не досягнута**.\n\n");
        md.append(String.format(Locale.US, "Фінальний NPV(6): $%,.2f%n%n", finalNpv));
        md.append("## 5. Quality Gate: **").append(pass ? "PASS" : "FAIL").append("**\n");
        if (!pass) md.append("\n> ⚠ Архітектурне попередження: тіло боргу занадто велике, "
            + "рефакторинг не окупається за 6 місяців. Потрібна поетапна декомпозиція боргу.\n");

        Files.createDirectories(outDir);
        Path out = outDir.resolve("FINANCIAL_LEDGER.md");
        Files.writeString(out, md.toString());

        System.out.printf(Locale.US,
            "[SQALE] ncloc=%.0f debt=%.1f h (%.1f d) TDD=%.2f%% calc=%s cloud=%s%n",
            ncloc, debtHours, debtDays, tdd, letter(tdd), cloudLetter);
        System.out.printf(Locale.US, "[ECON] Principal=$%.2f CostOfDelay=$%.2f/міс NPV6=$%.2f%n",
            principal, costOfDelay, finalNpv);
        System.out.println("[OK] " + out + " створено. Quality Gate: " + (pass ? "PASS" : "FAIL"));
    }
}
```

## 2.3. Запуск

Із кореня проєкту `labs3` (Windows):

```bat
set HOURLY_RATE=[40]
set OVERLOAD_COEFF=1.3
set DISCOUNT_RATE=0.01
scripts\lab9\run-simulator.cmd
```

Скрипт `scripts/lab9/run-simulator.cmd` (є аналог `.sh`) викликає:

```bash
java src/main/java/lab9/FinancialSimulator.java docs/lab9/report.json docs/lab9
```

📷 **[Місце для скріншоту №3: консоль із успішним запуском і повідомленням про створення FINANCIAL_LEDGER.md]**

## 2.4. Згенерований FINANCIAL_LEDGER.md

```markdown
[вставте повний вміст docs/lab9/FINANCIAL_LEDGER.md]
```

📷 **[Місце для скріншоту №4: FINANCIAL_LEDGER.md, відкритий у редакторі/Obsidian, з таблицею NPV і статусом PASS/FAIL]**

## 2.5. Аналітичний висновок щодо Software Economics

Cost of Delay зростає лінійно з розміром системи (ncloc), а тіло боргу залежить від sqale_index. Тому швидкість окупності визначає співвідношення цих двох величин, тобто по суті щільність боргу TDD. Для проєкту [назва] отримано: Principal = $[___], Cost of Delay = $[___]/міс, payback на [N]-му місяці, NPV(6) = $[___], Quality Gate: [PASS/FAIL].

Чим більша кодова база за невеликого боргу на рядок, тим вищі щомісячні втрати від регресій відносно вартості виправлення, і рефакторинг окупається швидше. Висока щільність боргу підвищує Principal і відсуває окупність. Дисконтування (1% на місяць) трохи зменшує вартість майбутніх потоків, але на горизонті 6 місяців впливає слабо. Для великих Enterprise-проєктів це означає, що борг доцільно гасити поетапно, починаючи з модулів із найвищою щільністю боргу.

---

# Завдання 3. Функціональне вимірювання (FPA та UCP)

## 3.1. Специфікація реверс-інжиніринг початкових даних

**Обраний модуль:** [назва модуля/папки], [3–5 класів]
**Шлях у репозиторії:** [path/to/module]

**ORM-сутності / структури даних:**

| Сутність | Файл | Поля (ключові) | Читає/пише модуль |
|---|---|---|---|
| [Entity1] | [файл] | [...] | пише → ILF |
| [Entity2] | [файл] | [...] | лише читає → EIF |

**Публічні методи / ендпоінти:**

| № | Сигнатура / маршрут | Тип операції | Клас FPA |
|---|---|---|---|
| 1 | [POST /api/...] | створення даних | EI |
| 2 | [GET /api/...] | зчитування без обчислень | EQ |
| 3 | [GET /api/report] | обчислення/звіт | EO |

**Актори:** [наприклад: Користувач (GUI), Зовнішній сервіс (API), CLI]

**Use Cases:** [UC1: ..., UC2: ..., ...]

📷 **[Місце для скріншоту №5: фрагменти коду (контролер, сутності), з яких зібрано дані]**

## 3.2. UML Use Case діаграма

📷 **[Місце для діаграми №6: Use Case діаграма з Draw.io: актори, прецеденти, зв'язки]**

## 3.3. FPA Калькулятор (IFPUG Ledger)

Стандартні ваги IFPUG:

| Тип | Простий | Середній | Складний |
|---|---|---|---|
| ILF | 7 | 10 | 15 |
| EIF | 5 | 7 | 10 |
| EI | 3 | 4 | 6 |
| EO | 4 | 5 | 7 |
| EQ | 3 | 4 | 6 |

| Елемент | Категорія | Складність | Вага | Обґрунтування складності |
|---|---|---|---|---|
| [Entity1] | ILF | [Простий/Серед./Складний] | [__] | [кількість полів/зв'язків] |
| [Entity2] | EIF | [__] | [__] | [__] |
| [POST ...] | EI | [__] | [__] | [__] |
| [GET ...] | EQ | [__] | [__] | [__] |
| [GET report] | EO | [__] | [__] | [__] |
| **Разом** | | | **[___] FP** | |

Підсумок: FP = Σ ваг = **[___]**.

📷 **[Місце для скріншоту №7: Google-таблиця / LibreOffice Calc із розрахунком FPA]**

## 3.3. UCP Матриця Карнера

**Актори (UAW):** Простий = 1, Середній = 2, Складний = 3.

| Актор | Тип взаємодії | Складність | Бали |
|---|---|---|---|
| [Актор 1] | [GUI] | Складний | 3 |
| [Актор 2] | [HTTP] | Середній | 2 |
| [Актор 3] | [API/CLI] | Простий | 1 |
| **UAW** | | | **[___]** |

**Use Cases (UUCW):** ≤ 3 транзакції = 5, 4–7 = 10, > 7 = 15.

| Use Case | Кількість транзакцій | Складність | Бали |
|---|---|---|---|
| [UC1] | [__] | [__] | [__] |
| [UC2] | [__] | [__] | [__] |
| **UUCW** | | | **[___]** |

- UUCP = UAW + UUCW = [___] + [___] = **[___]**
- TCF = 1.0, ECF = 1.0
- **UCP = UUCP × TCF × ECF = [___]**

📷 **[Місце для скріншоту №8: таблиця розрахунку UCP]**

## 3.4. Звіт про зворотне калібрування

Витрати з Git-логу модуля:

```bash
git log --follow --format="%h %an %ad" --date=short -- [path/to/module]
```

📷 **[Місце для скріншоту №9: вивід git log по модулю]**

- Кількість комітів: [___]; авторів: [___]; період: [___]
- Умовна оцінка трудовитрат: [___] людино-годин (метод оцінки: [наприклад, 2 год на коміт / сесії коміт-активності])
- **PF = Трудовитрати / UCP = [___] / [___] = [___] людино-год на 1 UCP**

**Аналітичний висновок Lead Engineer:** Індекс PF фіксує реальну продуктивність команди в годинах на одну точку прецедентів. Коли надходить Change Request, його функціональний розмір оцінюється в UCP ще на етапі аналізу, і потрібні трудовитрати та бюджет обчислюються як `UCP × PF × HOURLY_RATE × OVERLOAD_COEFF`, ще до написання коду. Це зменшує ризик недооцінки, дає підставу для переговорів із замовником і дозволяє порівнювати оцінки з фактом, щоб уточнювати PF з кожним релізом. Обмеження: PF отримано на одному модулі та на умовних трудовитратах, тому для іншого стеку чи складності слід додати запас і періодично перекалібровувати модель.

**Різниця FPA та UCP:** FPA вимірює розмір за даними та транзакціями з точки зору користувача (ILF/EIF/EI/EO/EQ) і не залежить від технології. UCP оцінює розмір за прецедентами та акторами, тому його можна застосувати вже на рівні вимог і діаграм Use Case.

---

# Лог валідації ШІ-Техліда

[Вставте протокол проходження краш-тесту згідно з інструкцією та лог діалогу зі ШІ.]

📷 **[Місце для скріншоту №10: лог валідації / діалогу]**

---

# Загальний висновок

[3–5 речень: що виконано, ключові числа (ncloc, TDD, Principal, NPV, payback, FP, UCP, PF), чи пройдено Quality Gate, практична цінність методів.]