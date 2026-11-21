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