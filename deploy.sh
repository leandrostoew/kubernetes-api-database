#!/bin/bash

# Script para deploy completo da aplicação no Kubernetes
# Autor: Rocketseat Challenge

set -e

echo "🚀 Iniciando deploy da aplicação Kubernetes Demo..."

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Função para log colorido
log() {
    echo -e "${BLUE}[$(date +'%Y-%m-%d %H:%M:%S')]${NC} $1"
}

success() {
    echo -e "${GREEN}✅ $1${NC}"
}

warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

error() {
    echo -e "${RED}❌ $1${NC}"
}

# Verificar se kubectl está instalado
if ! command -v kubectl &> /dev/null; then
    error "kubectl não está instalado. Por favor, instale o kubectl primeiro."
    exit 1
fi

# Verificar se o cluster está acessível
if ! kubectl cluster-info &> /dev/null; then
    error "Não é possível conectar ao cluster Kubernetes. Verifique sua configuração."
    exit 1
fi

success "Cluster Kubernetes acessível"

# Criar namespace se não existir
log "Criando namespace 'kubernetes-demo'..."
kubectl create namespace kubernetes-demo --dry-run=client -o yaml | kubectl apply -f -
success "Namespace criado/verificado"

# Aplicar secrets
log "Aplicando secrets..."
kubectl apply -f k8s/secrets.yaml -n kubernetes-demo
success "Secrets aplicados"

# Aplicar PersistentVolume
log "Aplicando PersistentVolume..."
kubectl apply -f k8s/secrets.yaml -n kubernetes-demo
success "PersistentVolume aplicado"

# Aplicar PostgreSQL
log "Deployando PostgreSQL..."
kubectl apply -f k8s/postgres-deployment.yaml -n kubernetes-demo
success "PostgreSQL deployado"

# Aguardar PostgreSQL estar pronto
log "Aguardando PostgreSQL estar pronto..."
kubectl wait --for=condition=ready pod -l app=postgres -n kubernetes-demo --timeout=300s
success "PostgreSQL está pronto"

# Aplicar API
log "Deployando API..."
kubectl apply -f k8s/api-deployment.yaml -n kubernetes-demo
success "API deployada"

# Aguardar API estar pronta
log "Aguardando API estar pronta..."
kubectl wait --for=condition=ready pod -l app=kubernetes-demo-api -n kubernetes-demo --timeout=300s
success "API está pronta"

# Aplicar Ingress
log "Aplicando Ingress..."
kubectl apply -f k8s/ingress.yaml -n kubernetes-demo
success "Ingress aplicado"

# Executar migração do banco
log "Executando migração do banco de dados..."
kubectl run db-migration --image=kubernetes-demo-api:latest --rm -i --restart=Never -n kubernetes-demo -- \
  node src/database/migrate.js
success "Migração executada"

# Mostrar status dos pods
log "Status dos pods:"
kubectl get pods -n kubernetes-demo

# Mostrar serviços
log "Serviços disponíveis:"
kubectl get services -n kubernetes-demo

# Mostrar ingress
log "Ingress configurado:"
kubectl get ingress -n kubernetes-demo

# Informações de acesso
echo ""
echo "🎉 Deploy concluído com sucesso!"
echo ""
echo "📋 Informações de acesso:"
echo "   Namespace: kubernetes-demo"
echo "   API Service: api-service"
echo "   PostgreSQL Service: postgres-service"
echo ""
echo "🌐 Para acessar a aplicação:"
echo "   NodePort: kubectl port-forward -n kubernetes-demo svc/api-service-nodeport 3000:3000"
echo "   Ingress: Adicione '127.0.0.1 kubernetes-demo.local' ao /etc/hosts"
echo ""
echo "🔧 Comandos úteis:"
echo "   Ver logs da API: kubectl logs -f -l app=kubernetes-demo-api -n kubernetes-demo"
echo "   Ver logs do PostgreSQL: kubectl logs -f -l app=postgres -n kubernetes-demo"
echo "   Acessar pod da API: kubectl exec -it -l app=kubernetes-demo-api -n kubernetes-demo -- /bin/sh"
echo "   Acessar PostgreSQL: kubectl exec -it -l app=postgres -n kubernetes-demo -- psql -U postgres -d kubernetes_demo"
echo ""
echo "🧹 Para remover tudo: kubectl delete namespace kubernetes-demo"
