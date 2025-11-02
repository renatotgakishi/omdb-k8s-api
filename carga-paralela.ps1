$jobs = @()
for ($i = 0; $i -lt 50; $i++) {
    $jobs += Start-Job -ScriptBlock {
        for ($j = 0; $j -lt 20; $j++) {
            Invoke-WebRequest -Uri "http://localhost:5022/filme/games" -UseBasicParsing | Out-Null
            Start-Sleep -Milliseconds 100
        }
    }
}

# Aguarda todos os jobs terminarem
$jobs | ForEach-Object { $_ | Wait-Job }