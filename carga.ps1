for ($i = 0; $i -lt 100; $i++) {
    Invoke-WebRequest -Uri "http://localhost:5022/filme/games" -UseBasicParsing
    Start-Sleep -Milliseconds 200
}