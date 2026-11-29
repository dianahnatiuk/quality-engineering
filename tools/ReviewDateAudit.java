import java.io.IOException;
import java.nio.file.*;
import java.time.LocalDate;
import java.util.*;
import java.util.stream.Stream;

/**
 * ЛР№11, Завдання 3: безперервний аудит актуальності документації.
 * Читає front matter у docs/**.md і виводить сторінки з простроченим review_date.
 * Архівні каталоги (lab*, sca, javadoc) і сторінки зі status: deprecated пропускаються.
 * Запуск: java -Dstdout.encoding=UTF-8 tools/ReviewDateAudit.java docs [--fail]
 */
public class ReviewDateAudit {

    public static void main(String[] args) throws IOException {
        Path root = Path.of(args.length > 0 && !args[0].startsWith("--") ? args[0] : "docs");
        boolean failOnOverdue = Arrays.asList(args).contains("--fail");
        LocalDate today = LocalDate.now();

        List<Path> files;
        try (Stream<Path> s = Files.walk(root)) {
            files = s.filter(p -> p.toString().endsWith(".md"))
                    .filter(p -> !skipped(root.relativize(p)))
                    .sorted().toList();
        }

        int overdue = 0, deprecated = 0;
        for (Path p : files) {
            Map<String, String> meta = frontMatter(Files.readAllLines(p));
            if (meta.isEmpty()) {
                System.out.println("[WARN] немає front matter: " + p);
                continue;
            }
            if ("deprecated".equals(meta.get("status"))) {
                deprecated++;
                System.out.println("[DEPRECATED] " + p + "  replaced_by=" + meta.getOrDefault("replaced_by", "?"));
                continue;
            }
            String rd = meta.get("review_date");
            if (rd == null) {
                System.out.println("[WARN] немає review_date: " + p);
            } else if (LocalDate.parse(rd).isBefore(today)) {
                overdue++;
                System.out.println("[OVERDUE] " + p + "  review_date=" + rd
                        + "  owner=" + meta.getOrDefault("owner", "?"));
            }
        }
        System.out.println("Дата аудиту: " + today + ", перевірено файлів: " + files.size()
                + ", прострочено: " + overdue + ", deprecated: " + deprecated);
        if (failOnOverdue && overdue > 0) System.exit(1);
    }

    static boolean skipped(Path rel) {
        for (int i = 0; i < rel.getNameCount() - 1; i++) {
            String s = rel.getName(i).toString();
            if (s.startsWith("lab") || s.equals("sca") || s.equals("javadoc")) return true;
        }
        return false;
    }

    static Map<String, String> frontMatter(List<String> lines) {
        Map<String, String> meta = new HashMap<>();
        if (lines.isEmpty() || !lines.get(0).replace("\uFEFF", "").trim().equals("---")) return meta;
        for (int i = 1; i < lines.size(); i++) {
            String line = lines.get(i);
            if (line.trim().equals("---")) break;
            int colon = line.indexOf(':');
            if (colon < 0) continue;
            String key = line.substring(0, colon).trim();
            String value = line.substring(colon + 1).trim();
            int hash = value.indexOf(" #");
            if (hash >= 0) value = value.substring(0, hash).trim();
            meta.put(key, value);
        }
        return meta;
    }
}
