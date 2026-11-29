# Lab10 Task 3: controlled behaviour change WITHOUT any documentation update.
# Adds GET /api/health to MainService (readiness: reports whether Pricing Service on :9001 is reachable).
$p = 'src/main/java/lab2/service/MainService.java'
$t = [IO.File]::ReadAllText((Resolve-Path $p))
if ($t -match 'HealthHandler') { Write-Host 'Already applied'; exit 0 }

$a1 = 'server.createContext("/control", new ControlHandler());'
$n1 = $a1 + "`n        server.createContext(`"/api/health`", new HealthHandler());"
if (-not $t.Contains($a1)) { throw 'anchor 1 not found' }
$t = $t.Replace($a1, $n1)

$a2 = '    private static String escape(String s) {'
$handler = @'
    private final class HealthHandler implements HttpHandler {
        @Override
        public void handle(HttpExchange ex) throws IOException {
            boolean pricingUp;
            try {
                HttpRequest req = HttpRequest.newBuilder()
                        .uri(URI.create("http://" + EXTERNAL_HOST + ":" + EXTERNAL_PORT + "/control"))
                        .timeout(Duration.ofMillis(300))
                        .GET()
                        .build();
                pricingUp = httpClient.send(req, HttpResponse.BodyHandlers.discarding()).statusCode() == 200;
            } catch (IOException e) {
                pricingUp = false;
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                pricingUp = false;
            }
            respond(ex, pricingUp ? 200 : 503,
                    "{\"status\":\"" + (pricingUp ? "UP" : "DEGRADED") + "\",\"pricing\":\"" + (pricingUp ? "UP" : "DOWN") + "\"}");
        }
    }


'@
if (-not $t.Contains($a2)) { throw 'anchor 2 not found' }
$t = $t.Replace($a2, $handler + $a2)
[IO.File]::WriteAllText((Resolve-Path $p), $t, (New-Object Text.UTF8Encoding $false))
git diff --stat -- $p
