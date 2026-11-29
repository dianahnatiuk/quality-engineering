import java.io.IOException;
import java.nio.file.*;
import java.util.*;

/**
 * ЛР№11, Завдання 1: після git mv додає front matter-паспорти, виправляє відносні
 * посилання та дописує блок «Див. також» (зв'язність графа Obsidian).
 * Ідемпотентний: повторний запуск нічого не дублює.
 * Запуск з кореня проєкту: java -Dstdout.encoding=UTF-8 tools/DocsPassport.java
 */
public class DocsPassport {

    static final String OWNER = "dianahnatiuk";
    static final String GH = "https://github.com/dianahnatiuk/quality-engineering/blob/main/";

    /** Опис паспорта документа. seeAlso: елементи "Підпис|відносне посилання". */
    record Spec(String reviewDate, String tags, String adrStatus, List<String> seeAlso) {}

    static final Map<String, Spec> SPECS = new LinkedHashMap<>();
    static {
        SPECS.put("docs/architecture/sdd.md", new Spec("2027-05-21", "architecture", null, List.of(
                "ISD|isd.md",
                "ADR-0001|adr/0001-java-jdk-http-stack.md",
                "ADR-0002|adr/0002-retry-fallback-value-objects.md",
                "ADR-0003|adr/0003-documentation-as-code.md",
                "Матриця аудиторій|audience-matrix.md",
                "API-довідка|../api/index.md",
                "Тести|../developer/testing.md")));
        SPECS.put("docs/architecture/isd.md", new Spec("2027-02-20", "architecture, ops", null, List.of(
                "SDD|sdd.md",
                "ADR-0001|adr/0001-java-jdk-http-stack.md",
                "ADR-0003|adr/0003-documentation-as-code.md",
                "Регламент підтримки|../developer/maintenance.md",
                "Handover|../developer/handover.md")));
        SPECS.put("docs/architecture/audience-matrix.md", new Spec("2027-02-20", "architecture", null, List.of(
                "SDD|sdd.md",
                "ISD|isd.md",
                "Тести|../developer/testing.md",
                "Регламент підтримки|../developer/maintenance.md")));
        SPECS.put("docs/architecture/adr/0001-java-jdk-http-stack.md", new Spec("2027-05-21", "architecture", "accepted", List.of(
                "SDD|../sdd.md",
                "ISD|../isd.md",
                "ADR-0002|0002-retry-fallback-value-objects.md",
                "ADR-0004|0004-api-first-openapi.md")));
        SPECS.put("docs/architecture/adr/0002-retry-fallback-value-objects.md", new Spec("2027-05-21", "architecture", "accepted", List.of(
                "SDD|../sdd.md",
                "ADR-0001|0001-java-jdk-http-stack.md",
                "Тести (RetryValueObjectsTest)|../../developer/testing.md")));
        SPECS.put("docs/developer/testing.md", new Spec("2027-02-20", "ops", null, List.of(
                "SDD §4 (контракти)|../architecture/sdd.md",
                "API-довідка|../api/index.md",
                "Регламент підтримки|maintenance.md",
                "CONTRIBUTING|CONTRIBUTING.md")));
        SPECS.put("docs/developer/maintenance.md", new Spec("2027-02-20", "ops", null, List.of(
                "ISD|../architecture/isd.md",
                "Handover|handover.md",
                "CONTRIBUTING (docs-or-don't-merge)|CONTRIBUTING.md",
                "Тести|testing.md")));
        SPECS.put("docs/developer/handover.md", new Spec("2027-02-20", "ops", null, List.of(
                "SDD|../architecture/sdd.md",
                "ISD|../architecture/isd.md",
                "ADR-0001|../architecture/adr/0001-java-jdk-http-stack.md",
                "Регламент підтримки|maintenance.md",
                "CONTRIBUTING|CONTRIBUTING.md")));
    }

    /** Виправлення посилань і шляхів після переносу з docs/lab10. */
    static final String[][] REPLACE = {
            {"(architecture/adr/", "(adr/"},
            {"(../../README.md)", "(" + GH + "README.md)"},
            {"(../sdd.md)", "(sdd.md)"},
            {"(../isd.md)", "(isd.md)"},
            {"(../architecture/adr/)", "(adr/0001-java-jdk-http-stack.md)"},
            {"`docs/sdd.md`", "`docs/architecture/sdd.md`"},
            {"`docs/isd.md`", "`docs/architecture/isd.md`"},
            {"`docs/maintenance.md`", "`docs/developer/maintenance.md`"},
            {"`docs/testing.md`", "`docs/developer/testing.md`"},
            {"`docs/handover.md`", "`docs/developer/handover.md`"},
    };

    public static void main(String[] args) throws IOException {
        for (var e : SPECS.entrySet()) {
            Path p = Path.of(e.getKey());
            if (!Files.exists(p)) {
                System.out.println("[SKIP] немає файлу: " + p);
                continue;
            }
            String text = Files.readString(p).replace("\uFEFF", "");
            String nl = text.contains("\r\n") ? "\r\n" : "\n";
            StringBuilder log = new StringBuilder();

            String fixed = text;
            for (String[] r : REPLACE) fixed = fixed.replace(r[0], r[1]);
            if (!fixed.equals(text)) log.append(" links");
            text = fixed;

            if (!text.startsWith("---")) {
                text = frontMatter(e.getValue(), nl) + text;
                log.append(" front-matter");
            }
            if (!text.contains("## Див. також")) {
                if (!text.endsWith("\n")) text += nl;
                StringBuilder sb = new StringBuilder(text).append(nl)
                        .append("## Див. також").append(nl).append(nl);
                for (String item : e.getValue().seeAlso()) {
                    String[] parts = item.split("\\|", 2);
                    sb.append("- [").append(parts[0]).append("](").append(parts[1]).append(")").append(nl);
                }
                text = sb.toString();
                log.append(" see-also");
            }
            Files.writeString(p, text);
            System.out.println("[OK] " + p + " :" + (log.length() == 0 ? " без змін" : log));
        }
    }

    static String frontMatter(Spec s, String nl) {
        StringBuilder sb = new StringBuilder("---").append(nl);
        sb.append("owner: ").append(OWNER).append(nl);
        sb.append("status: published").append(nl);
        sb.append("review_date: ").append(s.reviewDate()).append(nl);
        if (s.adrStatus() != null) sb.append("adr_status: ").append(s.adrStatus()).append(nl);
        sb.append("tags: [").append(s.tags()).append("]").append(nl);
        sb.append("---").append(nl).append(nl);
        return sb.toString();
    }
}
