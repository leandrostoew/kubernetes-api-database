#!/bin/bash

# Script para build e push da imagem Docker
# Autor: Rocketseat Challenge

set -e

echo "🐳 Buildando imagem Docker para Kubernetes Demo..."

# Configurações
IMAGE_NAME="kubernetes-demo-api"
TAG="latest"
REGISTRY="your-registry.com"  # Altere para seu registry

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

log() {
    echo -e "${BLUE}[$(date +'%Y-%m-%d %H:%M:%S')]${NC} $1"
}

success() {
    echo -e "${GREEN}✅ $1${NC}"
}

error() {
    echo -e "${RED}❌ $1${NC}"
}

# Verificar se Docker está rodando
if ! docker info &> /dev/null; then
    error "Docker não está rodando. Por favor, inicie o Docker primeiro."
    exit 1
fi

success "Docker está rodando"

# Build da imagem
log "Buildando imagem Docker..."
docker build -t ${IMAGE_NAME}:${TAG} .
success "Imagem buildada: ${IMAGE_NAME}:${TAG}"

# Tag para registry (opcional)
if [ ! -z "$REGISTRY" ] && [ "$REGISTRY" != "your-registry.com" ]; then
    log "Criando tag para registry..."
    docker tag ${IMAGE_NAME}:${TAG} ${REGISTRY}/${IMAGE_NAME}:${TAG}
    success "Tag criada: ${REGISTRY}/${IMAGE_NAME}:${TAG}"
    
    # Push para registry (opcional)
    read -p "Deseja fazer push para o registry? (y/N): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        log "Fazendo push para registry..."
        docker push ${REGISTRY}/${IMAGE_NAME}:${TAG}
        success "Push concluído!"
    fi
fi

# Mostrar imagens locais
log "Imagens Docker locais:"
docker images | grep ${IMAGE_NAME}

echo ""
echo "🎉 Build concluído com sucesso!"
echo ""
echo "📋 Próximos passos:"
echo "   1. Atualize o arquivo k8s/api-deployment.yaml com a imagem correta"
echo "   2. Execute ./deploy.sh para fazer deploy no Kubernetes"
echo ""
echo "🔧 Comandos úteis:"
echo "   Executar localmente: docker run -p 3000:3000 ${IMAGE_NAME}:${TAG}"
echo "   Ver logs: docker logs <container_id>"
echo "   Remover imagem: docker rmi ${IMAGE_NAME}:${TAG}"
