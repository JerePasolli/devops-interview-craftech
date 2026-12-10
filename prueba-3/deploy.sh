#!/bin/bash
# Despliega una imagen en un ambiente. Si falla, vuelve a la versión anterior.
# Uso: ./deploy.sh <staging|production> <imagen>
set -e
AMBIENTE=$1
IMAGEN=$2

kubectl get namespace "$AMBIENTE" > /dev/null 2>&1 || kubectl create namespace "$AMBIENTE"

# La imagen es privada. El pipeline pasa el token del job para que Kubernetes la descargue:
# vence al terminar el job, cuando el nodo ya tiene la imagen.
if [ -n "$REGISTRY_TOKEN" ]; then
  kubectl create secret docker-registry ghcr -n "$AMBIENTE" \
    --docker-server=ghcr.io --docker-username="$GITHUB_ACTOR" --docker-password="$REGISTRY_TOKEN" \
    --dry-run=client -o yaml | kubectl apply -f -
fi

sed "s|IMAGEN|$IMAGEN|" "$(dirname "$0")/k8s.yaml" | kubectl apply -n "$AMBIENTE" -f -

if ! kubectl rollout status deployment/web -n "$AMBIENTE" --timeout=90s; then
  echo "El deploy falló: se vuelve a la versión anterior"
  kubectl rollout undo deployment/web -n "$AMBIENTE"
  exit 1
fi
