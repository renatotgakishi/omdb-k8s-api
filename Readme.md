# OMDb Minimal API on Kubernetes with Minikube

Este projeto demonstra como executar uma API .NET minimalista que consome dados do OMDb (Open Movie Database) em um cluster Kubernetes local usando o Minikube. Ele inclui deploy automatizado com Kustomize, escalonamento automático com HPA e visualização via Kubernetes Dashboard.

---

## 🚀 Tecnologias Utilizadas

- [.NET 8 Minimal API](https://learn.microsoft.com/aspnet/core)
- [Docker](https://www.docker.com/)
- [Kubernetes](https://kubernetes.io/)
- [Minikube](https://minikube.sigs.k8s.io/)
- [Kustomize](https://kustomize.io/)
- [Kubernetes Dashboard](https://kubernetes.io/docs/tasks/access-application-cluster/web-ui-dashboard/)
- [OMDb API](https://www.omdbapi.com/)

---

## 📁 Estrutura do Projeto
OmdbMinimalApi/ 
├── Dockerfile 
├── Program.cs 
├── k8s/ 
│   ├── base/ 
│   │   ├── deployment.yaml 
│   │   ├── service.yaml 
│   │   ├── hpa.yaml 
│   │   ├── metrics-server.yaml 
│   │   └── kustomization.yaml 
│   └── overlays/ 
│       └── dev/ 
│           └── kustomization.yaml


---

## ⚙️ Pré-requisitos

- Docker instalado
- Minikube instalado e configurado
- `kubectl` instalado
- OMDb API Key (cadastre-se em [omdbapi.com](https://www.omdbapi.com/apikey.aspx))

---

## 🛠️ Passo a Passo

### 1. Iniciar o Minikube

```bash
minikube start

2. Usar o Docker interno do Minikube
No PowerShell:

& minikube -p minikube docker-env | Invoke-Expression

3. Build da imagem da API
docker build -t omdb-api .


4. Aplicar os manifests com Kustomize

5. Acessar a API via navegador
minikube service dev-omdb-api-service


Isso abrirá o Swagger da API no navegador.

6. Abrir o Dashboard
minikube dashboard


Testar o HPA (Horizontal Pod Autoscaler)
Gerar carga com PowerShell:

for ($i = 0; $i -lt 100; $i++) {
    Invoke-WebRequest -Uri "http://<IP>:<PORT>/filme/vida" -Headers @{Accept="*/*"} | Out-Null
}

Verificar escalonamento:
kubectl get hpa -w
kubectl get pods -w
kubectl top pods



🧩 Sobre o Kustomize
Este projeto usa Kustomize para organizar os manifests Kubernetes em:
- base/: arquivos genéricos reutilizáveis
- overlays/dev/: configurações específicas para ambiente de desenvolvimento
Você pode criar novos overlays para staging, prod, etc.

📌 Observações
- O metrics-server.yaml está incluído para habilitar o HPA localmente
- O tipo de serviço usado é NodePort, ideal para Minikube
- A imagem da API é buildada diretamente no Docker do Minikube (não é necessário Docker Hub)

📬 Contato
Desenvolvido por Renato Kishi
📍 São Paulo, Brasil
🔗 OMDb API




