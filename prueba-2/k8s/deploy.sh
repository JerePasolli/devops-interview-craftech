#!/bin/bash
# Levanta la Prueba 2 en minikube y la deja abierta en http://localhost:8081
# Uso: ./k8s/deploy.sh (desde prueba-2/)
set -e
cd "$(dirname "$0")/.."

if [ ! -f .env ]; then
  echo "Falta el archivo .env: cp .env.example .env"
  exit 1
fi

minikube status > /dev/null 2>&1 || minikube start
# El Ingress necesita un controlador: minikube trae ingress-nginx como addon
minikube addons enable ingress

# Las imágenes se construyen con el Docker local y se cargan en minikube: no hace falta un registry
docker build -t prueba-2-backend:local backend
docker build -t prueba-2-frontend:local frontend
minikube image load prueba-2-backend:local
minikube image load prueba-2-frontend:local

kubectl get namespace prueba-2 > /dev/null 2>&1 || kubectl create namespace prueba-2

# Las claves salen del mismo .env que usa docker compose, que no se sube al repositorio
kubectl create secret generic app -n prueba-2 --from-env-file=.env \
  --dry-run=client -o yaml | kubectl apply -f -

kubectl apply -n prueba-2 -f k8s/
kubectl wait -n prueba-2 --for=condition=available deployment --all --timeout=180s

echo "Lista en http://localhost:8081. Ctrl+C corta el acceso, pero la app sigue corriendo."
kubectl port-forward -n ingress-nginx service/ingress-nginx-controller 8081:80
