# 📋 Instruções para Configurar o Repositório GitHub - Kubernetes

## 1. Criar Repositório no GitHub

1. Acesse [GitHub](https://github.com) e faça login
2. Clique em "New repository" ou acesse https://github.com/new
3. Configure o repositório:
   - **Repository name**: `kubernetes-api-database`
   - **Description**: `API Node.js com PostgreSQL deployada no Kubernetes - Rocketseat Challenge`
   - **Visibility**: Public (para compartilhar no site da Rocketseat)
   - **Initialize**: ❌ NÃO marque nenhuma opção (já temos os arquivos)

## 2. Conectar Repositório Local ao GitHub

Execute os seguintes comandos no terminal:

```bash
cd /home/leandro/Projetos/Rocketseat/Docker/kubernetes

# Adicionar remote origin (substitua USERNAME pelo seu usuário GitHub)
git remote add origin https://github.com/USERNAME/kubernetes-api-database.git

# Fazer push do código
git push -u origin main
```

## 3. Testar o Projeto Localmente

### Pré-requisitos
- Docker instalado
- Kubernetes cluster (minikube, kind, GKE, EKS, etc.)
- kubectl configurado

### Deploy no Kubernetes

```bash
# 1. Build da imagem Docker
./build.sh

# 2. Deploy completo no Kubernetes
./deploy.sh

# 3. Verificar status
kubectl get pods -n kubernetes-demo
kubectl get services -n kubernetes-demo
```

### Acessar a Aplicação

```bash
# Via NodePort
kubectl port-forward -n kubernetes-demo svc/api-service-nodeport 3000:3000

# Acesse: http://localhost:3000
```

## 4. Endpoints da API

Após o deploy, você pode testar os seguintes endpoints:

- `GET /` - Informações da aplicação
- `GET /health` - Health check com status do banco
- `GET /api/users` - Listar usuários
- `POST /api/users` - Criar usuário
- `GET /api/users/:id` - Buscar usuário por ID
- `POST /api/auth/login` - Login com JWT
- `GET /api/database/info` - Informações do banco

### Exemplo de Criação de Usuário

```bash
curl -X POST http://localhost:3000/api/users \
  -H "Content-Type: application/json" \
  -d '{
    "name": "João Silva",
    "email": "joao@example.com",
    "password": "123456"
  }'
```

### Exemplo de Login

```bash
curl -X POST http://localhost:3000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "joao@example.com",
    "password": "123456"
  }'
```

## 5. Comandos Úteis para Kubernetes

```bash
# Ver logs da API
kubectl logs -f -l app=kubernetes-demo-api -n kubernetes-demo

# Ver logs do PostgreSQL
kubectl logs -f -l app=postgres -n kubernetes-demo

# Acessar pod da API
kubectl exec -it -l app=kubernetes-demo-api -n kubernetes-demo -- /bin/sh

# Acessar PostgreSQL
kubectl exec -it -l app=postgres -n kubernetes-demo -- psql -U postgres -d kubernetes_demo

# Escalar API
kubectl scale deployment api-deployment --replicas=5 -n kubernetes-demo

# Descrever recursos
kubectl describe deployment api-deployment -n kubernetes-demo
kubectl describe service api-service -n kubernetes-demo
```

## 6. Limpeza

```bash
# Remover tudo
kubectl delete namespace kubernetes-demo

# Ou remover recursos específicos
kubectl delete -f k8s/ -n kubernetes-demo
```

## 7. Compartilhar no Site da Rocketseat

Após o projeto estar funcionando:

1. Acesse o [site da Rocketseat](https://app.rocketseat.com.br/)
2. Vá na seção de desafios
3. Encontre o desafio de Kubernetes
4. Cole o link do seu repositório GitHub
5. Adicione uma descrição do projeto

## 🎯 Próximos Passos

- [ ] Criar repositório no GitHub
- [ ] Fazer push do código
- [ ] Testar deploy no Kubernetes
- [ ] Testar endpoints da API
- [ ] Compartilhar no site da Rocketseat
- [ ] Documentar experiência no README

## 🔧 Troubleshooting

### Problemas Comuns

1. **Pod não inicia**: Verifique os logs com `kubectl logs`
2. **API não conecta no banco**: Verifique se o PostgreSQL está rodando
3. **Ingress não funciona**: Verifique se o NGINX Ingress Controller está instalado
4. **PersistentVolume não monta**: Verifique se o storage class está disponível

### Logs Importantes

```bash
# Logs da API
kubectl logs -f -l app=kubernetes-demo-api -n kubernetes-demo

# Logs do PostgreSQL
kubectl logs -f -l app=postgres -n kubernetes-demo

# Eventos do namespace
kubectl get events -n kubernetes-demo
```

---

**Boa sorte com o desafio! 🚀**
