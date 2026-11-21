# LAB8 Task 1: metrics from SonarQube REST API (PowerShell)
#   $env:SONAR_TOKEN="..."; $env:PROJECT_KEY="labs3"; .\scripts\lab8\sonar-ck.ps1
param([string[]]$Files = @(
  "src/main/java/lab8/legacy/OrderProcessor.java",
  "src/main/java/lab8/infra/PaymentGateway.java",
  "src/main/java/lab8/model/Order.java"))

$SonarUrl = if ($env:SONAR_URL) { $env:SONAR_URL } else { "http://localhost:9000" }
$Out = "docs/lab8/sonar"
New-Item -ItemType Directory -Force $Out | Out-Null
$pair = $env:SONAR_TOKEN + ":"
$auth = @{ Authorization = "Basic " + [Convert]::ToBase64String([Text.Encoding]::ASCII.GetBytes($pair)) }

$wanted = "class_complexity","complexity","cognitive_complexity","coupling_between_objects","lcom4","cohesion_in_methods","depth_in_tree","ncloc","functions","classes"
$avail = (Invoke-RestMethod -Headers $auth -Uri "$SonarUrl/api/metrics/search?ps=500").metrics.key
$keys = $wanted | Where-Object { $avail -contains $_ }
$missing = $wanted | Where-Object { $avail -notcontains $_ }
$log = "$Out/requests.log"
"metricKeys: " + ($keys -join ",") | Tee-Object -FilePath $log
"NOT exposed by this server: " + ($missing -join " ") | Tee-Object -FilePath $log -Append
"(for these use: java tools/CkMetrics.java target/classes lab8)" | Tee-Object -FilePath $log -Append

foreach ($f in $Files + @($null)) {
  if ($f) { $component = $env:PROJECT_KEY + ":" + $f } else { $component = $env:PROJECT_KEY }
  $url = "$SonarUrl/api/measures/component?component=$component" + "&metricKeys=" + ($keys -join ",")
  "GET $url" | Tee-Object -FilePath $log -Append
  if ($f) { $name = $f -replace "/", "_" } else { $name = "project" }
  $json = Invoke-RestMethod -Headers $auth -Uri $url
  $json | ConvertTo-Json -Depth 6 | Tee-Object -FilePath "$Out/$name.json"
}