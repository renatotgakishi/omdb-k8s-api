Write-Host "🚀 Iniciando deploy da API OMDb no Kubernetes..."

# 1. Aplicar deployment, service e HPA
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml
kubectl apply -f hpa.yaml
Start-Sleep -Seconds 2

# 2. Aguardar pod ficar pronto
Write-Host "⏳ Aguardando pod ficar pronto..."
kubectl wait --for=condition=ready pod -l app=omdb-api --timeout=60s

# 3. Iniciar port-forward em nova janela
Write-Host "🌐 Abrindo acesso via navegador em http://localhost:5022/swagger"
Start-Process powershell -ArgumentList "kubectl port-forward svc/omdb-api-service 5022:80"

# 4. Iniciar carga paralela para simular uso de CPU
Write-Host "🔥 Iniciando carga para simular uso de CPU..."
$jobs = @()
for ($i = 0; $i -lt 100; $i++) {
    $jobs += Start-Job -ScriptBlock {
        for ($j = 0; $j -lt 30; $j++) {
            Invoke-WebRequest -Uri "http://localhost:5022/filme/games" -UseBasicParsing | Out-Null
            Start-Sleep -Milliseconds 50
        }
    }
}
$jobs | ForEach-Object { $_ | Wait-Job }

# 5. Abrir janelas para monitorar HPA e pods
Write-Host "📈 Monitorando HPA e pods em tempo real..."
Start-Process powershell -ArgumentList "kubectl get hpa -w"
Start-Process powershell -ArgumentList "kubectl get pods -w"