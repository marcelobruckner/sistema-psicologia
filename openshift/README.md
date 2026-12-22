# OpenShift Deployment

Manifestos específicos para deploy no OpenShift com Security Context Constraints.

## Diferenças do Kubernetes

- **PostgreSQL**: Usa imagem Red Hat oficial `registry.redhat.io/rhel8/postgresql-13`
- **Security Context**: Configurado para `runAsNonRoot: true`
- **Variáveis**: Usa `POSTGRESQL_*` em vez de `POSTGRES_*`
- **Routes**: Em vez de Ingress, usa OpenShift Routes

## Como usar

### Deploy completo
```bash
cd openshift
./deploy.sh
```

### Cleanup
```bash
cd openshift
./cleanup.sh
```

### Deploy manual
```bash
# 1. Namespace e configurações
oc apply -f namespace.yaml
oc apply -f secret.yaml
oc apply -f configmap.yaml
oc apply -f postgres-init-configmap.yaml

# 2. PostgreSQL
oc apply -f postgres-openshift.yaml

# 3. Backend
oc apply -f backend-openshift.yaml

# 4. Frontend
oc apply -f frontend.yaml

# 5. Route para acesso externo
oc expose service frontend-service -n psicologia
```

## Credenciais
- Username: `admin`
- Senha: `123`

## Verificar deployment
```bash
oc get pods -n psicologia
oc get route -n psicologia
```