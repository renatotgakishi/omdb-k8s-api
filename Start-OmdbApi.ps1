# Caminho base do projeto
$projectPath = "$PSScriptRoot"
$imageName = "omdb-api"

Write-Host "`nConstruindo imagem Docker..."
docker build -t $imageName $projectPath

if ($LASTEXITCODE -ne 0) {
    Write-Host "`nErro ao construir a imagem Docker. Abortando."
    exit 1
}

Write-Host "`nAplicando arquivos YAML..."
kubectl apply -f "$projectPath\deployment.yaml"
kubectl apply -f "$projectPath\service.yaml"
kubectl apply -f "$projectPath\hpa.yaml"

Start-Sleep -Seconds 5

Write-Host "`nVerificando pods..."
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