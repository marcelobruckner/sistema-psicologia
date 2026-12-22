#!/bin/bash

echo "Removendo recursos do Sistema Psicologia do OpenShift..."

# Remover route
oc delete route frontend-service -n psicologia --ignore-not-found=true

# Remover frontend
oc delete -f frontend.yaml --ignore-not-found=true

# Remover backend
oc delete -f backend-openshift.yaml --ignore-not-found=true

# Remover postgres
oc delete -f postgres-openshift.yaml --ignore-not-found=true

# Remover configmaps e secrets
oc delete -f postgres-init-configmap.yaml --ignore-not-found=true
oc delete -f configmap.yaml --ignore-not-found=true
oc delete -f secret.yaml --ignore-not-found=true

# Remover namespace
oc delete -f namespace.yaml --ignore-not-found=true

echo "✅ Todos os recursos foram removidos!"
echo "Para verificar: oc get all -n psicologia"