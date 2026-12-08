#!/bin/bash
# Despliega una imagen en un ambiente. Si falla, vuelve a la versión anterior.
# Uso: ./deploy.sh <staging|production> <imagen>
set -e
AMBIENTE=$1
IMAGEN=$2

kubectl get namespace "$AMBIENTE" > /dev/null 2>&1 || kubectl create namespace "$AMBIENTE"

sed "s|IMAGEN|$IMAGEN|" "$(dirname "$0")/k8s.yaml" | kubectl apply -n "$AMBIENTE" -f -

if ! kubectl rollout status deployment/web -n "$AMBIENTE" --timeout=90s; then
  echo "El deploy falló: se vuelve a la versión anterior"
  kubectl rollout undo deployment/web -n "$AMBIENTE"
  exit 1
fi
