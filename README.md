# 🚀 Implantação de API e Banco de Dados no Kubernetes

Este projeto demonstra a **implantação completa de uma API Node.js com PostgreSQL no Kubernetes**, incluindo configuração de serviços, secrets, persistent volumes e ingress para acesso externo.

## 📋 Sobre o Projeto

Este desafio implementa uma aplicação completa no Kubernetes com:
- **API Node.js** com Express e PostgreSQL
- **Banco de dados PostgreSQL** persistente
- **Secrets** para dados sensíveis
- **ConfigMaps** para configurações
- **PersistentVolumes** para dados do banco
- **Ingress** para acesso externo
- **Health checks** e probes

### 🎯 Objetivos

- Implementar aplicação Node.js com PostgreSQL
- Configurar recursos Kubernetes (Deployments, Services, Secrets)
- Implementar persistência de dados
- Configurar acesso externo via Ingress
- Automatizar deploy com scripts

## 🛠️ Tecnologias Utilizadas

- **Backend**: Node.js + Express
- **Database**: PostgreSQL 15
- **Containerização**: Docker
- **Orquestração**: Kubernetes
- **Autenticação**: JWT
- **Validação**: express-validator
- **Segurança**: bcryptjs, helmet

## 📁 Estrutura do Projeto

```
kubernetes/
├── src/
│   ├── app.js                 # Aplicação principal
│   └── database/
│       └── migrate.js         # Migração do banco
├── k8s/
│   ├── api-deployment.yaml    # Deploy da API
│   ├── postgres-deployment.yaml # Deploy do PostgreSQL
│   ├── secrets.yaml           # Secrets e PersistentVolume
│   └── ingress.yaml           # Ingress e NodePort
├── Dockerfile                 # Imagem da aplicação
├── package.json               # Dependências Node.js
├── deploy.sh                  # Script de deploy
├── build.sh                   # Script de build
└── README.md                  # Documentação
```

## 🚀 Funcionalidades da API

### Endpoints Disponíveis

- `GET /` - Informações da aplicação
- `GET /health` - Health check com status do banco
- `GET /api/users` - Listar usuários
- `POST /api/users` - Criar usuário
- `GET /api/users/:id` - Buscar usuário por ID
- `POST /api/auth/login` - Login com JWT
- `GET /api/database/info` - Informações do banco

### Características

- ✅ **API REST** completa com Express
- ✅ **Autenticação JWT** com bcryptjs
- ✅ **Validação** de dados com express-validator
- ✅ **Conexão PostgreSQL** com pool de conexões
- ✅ **Health checks** para Kubernetes
- ✅ **Graceful shutdown** para pods
- ✅ **Migração automática** do banco
- ✅ **Seeds** com dados de exemplo

## ☸️ Recursos Kubernetes

### 1. **API Deployment**
- **3 réplicas** para alta disponibilidade
- **Health checks** (liveness, readiness, startup)
- **Resource limits** e requests
- **Environment variables** via ConfigMap e Secrets
- **Graceful shutdown** configurado

### 2. **PostgreSQL Deployment**
- **PostgreSQL 15 Alpine** otimizado
- **PersistentVolume** para dados
- **Health checks** específicos do PostgreSQL
- **Resource limits** configurados
- **Secrets** para credenciais

### 3. **Services**
- **ClusterIP** para comunicação interna
- **NodePort** para acesso externo direto
- **Load balancing** automático

### 4. **Ingress**
- **NGINX Ingress** configurado
- **Múltiplos hosts** suportados
- **SSL redirect** configurável

### 5. **Secrets e ConfigMaps**
- **Secrets** para dados sensíveis (senhas, JWT)
- **ConfigMaps** para configurações
- **Base64 encoding** para segurança

## ⚙️ Configuração e Deploy

### Pré-requisitos

- **Kubernetes cluster** (minikube, kind, GKE, EKS, etc.)
- **kubectl** configurado
- **Docker** para build da imagem
- **NGINX Ingress Controller** (opcional)

### Deploy Rápido

```bash
# 1. Build da imagem Docker
./build.sh

# 2. Deploy completo no Kubernetes
./deploy.sh
```

### Deploy Manual

```bash
# 1. Criar namespace
kubectl create namespace kubernetes-demo

# 2. Aplicar secrets e PersistentVolume
kubectl apply -f k8s/secrets.yaml -n kubernetes-demo

# 3. Deploy PostgreSQL
kubectl apply -f k8s/postgres-deployment.yaml -n kubernetes-demo

# 4. Aguardar PostgreSQL estar pronto
kubectl wait --for=condition=ready pod -l app=postgres -n kubernetes-demo

# 5. Deploy API
kubectl apply -f k8s/api-deployment.yaml -n kubernetes-demo

# 6. Aguardar API estar pronta
kubectl wait --for=condition=ready pod -l app=kubernetes-demo-api -n kubernetes-demo

# 7. Aplicar Ingress
kubectl apply -f k8s/ingress.yaml -n kubernetes-demo

# 8. Executar migração
kubectl run db-migration --image=kubernetes-demo-api:latest --rm -i --restart=Never -n kubernetes-demo -- \
  node src/database/migrate.js
```

## 🌐 Acesso à Aplicação

### Via NodePort
```bash
kubectl port-forward -n kubernetes-demo svc/api-service-nodeport 3000:3000
# Acesse: http://localhost:3000
```

### Via Ingress
```bash
# Adicione ao /etc/hosts (Linux/Mac) ou C:\Windows\System32\drivers\etc\hosts (Windows)
127.0.0.1 kubernetes-demo.local

# Acesse: http://kubernetes-demo.local
```

## 🔧 Comandos Úteis

### Monitoramento
```bash
# Status dos pods
kubectl get pods -n kubernetes-demo

# Logs da API
kubectl logs -f -l app=kubernetes-demo-api -n kubernetes-demo

# Logs do PostgreSQL
kubectl logs -f -l app=postgres -n kubernetes-demo

# Status dos serviços
kubectl get services -n kubernetes-demo

# Status do ingress
kubectl get ingress -n kubernetes-demo
```

### Debugging
```bash
# Acessar pod da API
kubectl exec -it -l app=kubernetes-demo-api -n kubernetes-demo -- /bin/sh

# Acessar PostgreSQL
kubectl exec -it -l app=postgres -n kubernetes-demo -- psql -U postgres -d kubernetes_demo

# Descrever recursos
kubectl describe deployment api-deployment -n kubernetes-demo
kubectl describe service api-service -n kubernetes-demo
```

### Escalabilidade
```bash
# Escalar API para 5 réplicas
kubectl scale deployment api-deployment --replicas=5 -n kubernetes-demo

# Escalar PostgreSQL (cuidado com dados!)
kubectl scale deployment postgres-deployment --replicas=1 -n kubernetes-demo
```

## 📊 Monitoramento e Observabilidade

### Health Checks
- **Liveness Probe**: Verifica se a aplicação está rodando
- **Readiness Probe**: Verifica se está pronta para receber tráfego
- **Startup Probe**: Aguarda inicialização completa

### Métricas Disponíveis
- **Uptime** da aplicação
- **Uso de memória** e CPU
- **Status da conexão** com PostgreSQL
- **Número de requisições** processadas

## 🛡️ Segurança

### Implementada
- **Secrets** para dados sensíveis
- **Non-root user** nos containers
- **Helmet** para headers de segurança
- **CORS** configurado
- **JWT** para autenticação
- **Bcrypt** para hash de senhas

### Recomendações Adicionais
- **Network Policies** para isolamento
- **Pod Security Standards**
- **RBAC** para controle de acesso
- **Image scanning** em produção

## 🔄 Fluxo de Desenvolvimento

1. **Desenvolvimento**: Modifique o código
2. **Build**: Execute `./build.sh`
3. **Deploy**: Execute `./deploy.sh`
4. **Teste**: Verifique os endpoints
5. **Monitoramento**: Acompanhe logs e métricas

## 📈 Benefícios do Kubernetes

- ✅ **Alta Disponibilidade**: Múltiplas réplicas
- ✅ **Escalabilidade**: Auto-scaling horizontal
- ✅ **Resilência**: Restart automático de pods
- ✅ **Persistência**: Dados seguros com PVs
- ✅ **Segurança**: Secrets e RBAC
- ✅ **Observabilidade**: Logs e métricas centralizadas
- ✅ **Portabilidade**: Funciona em qualquer cloud

## 🧹 Limpeza

```bash
# Remover tudo
kubectl delete namespace kubernetes-demo

# Remover apenas deployments
kubectl delete -f k8s/ -n kubernetes-demo
```

## 📚 Recursos Adicionais

- [Kubernetes Documentation](https://kubernetes.io/docs/)
- [PostgreSQL on Kubernetes](https://www.postgresql.org/docs/)
- [Docker Best Practices](https://docs.docker.com/develop/dev-best-practices/)
- [Node.js Production Practices](https://nodejs.org/en/docs/guides/)

## 🤝 Contribuição

1. Fork o projeto
2. Crie uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

## 📄 Licença

Este projeto está sob a licença MIT. Veja o arquivo `LICENSE` para mais detalhes.

## 🎓 Rocketseat

Este projeto faz parte do desafio de Kubernetes da Rocketseat, demonstrando implantação completa de aplicações em containers.

---

**Desenvolvido com ❤️ para a comunidade Rocketseat**
