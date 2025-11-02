Write-Host "Verificando pods..."
kubectl get pods

Write-Host "`nVerificando serviços..."
$svc = kubectl get svc omdb-api-service -o json | ConvertFrom-Json
$port = $svc.spec.ports[0].nodePort
$url = "http://localhost:$port/filme/games"

Write-Host "`nTestando requisição para $url"
try {
    $response = Invoke-WebRequest -Uri $url -UseBasicParsing
    Write-Host "`nResposta recebida:"
    Write-Host $response.Content
} catch {
    Write-Host "`nErro ao acessar a API:"
    Write-Host $_.Exception.Message
}

Write-Host "`nVerificando HPA..."
kubectl get hpa