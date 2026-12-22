#!/bin/bash

echo "Deploying Sistema Psicologia to OpenShift..."

# Aplicar namespace
oc apply -f namespace.yaml

# Aplicar secrets e configmaps
oc apply -f secret.yaml
oc apply -f configmap.yaml
oc apply -f postgres-init-configmap.yaml

# Aplicar banco de dados PostgreSQL (OpenShift)
oc apply -f postgres-openshift.yaml

# Aguardar postgres estar pronto
echo "Aguardando PostgreSQL..."
oc wait --for=condition=ready pod -l app=postgres -n psicologia --timeout=300s

# Aplicar backend (OpenShift)
oc apply -f backend-openshift.yaml

# Aguardar backend estar pronto
echo "Aguardando Backend..."
oc wait --for=condition=ready pod -l app=backend -n psicologia --timeout=600s

# Aplicar frontend
oc apply -f frontend.yaml

# Criar route para acesso externo
oc expose service frontend-service -n psicologia

echo "Deploy concluído!"
echo "Acesse via route:"
oc get route -n psicologia