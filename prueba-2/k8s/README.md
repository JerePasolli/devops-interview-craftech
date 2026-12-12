# Prueba 2 en Kubernetes (desafío adicional)

La misma aplicación del Docker Compose, desplegada en un cluster local de minikube.

```text
navegador ──localhost:8081──> Ingress ──/api──> backend (Django) ──> db (PostgreSQL)
                                 └─────/──────> frontend (nginx + React)
```

## Levantarla

Hace falta Docker, minikube y kubectl. La primera vez tarda unos minutos.

```bash
cd prueba-2
cp .env.example .env   # si todavía no existe
./k8s/deploy.sh
```

El script arranca minikube si está apagado, activa el Ingress, construye las imágenes y las carga en minikube, crea el Secret con las claves y aplica los manifests. Cuando todo responde, la app queda en <http://localhost:8081>: crear un usuario en **Sign UP** e iniciar sesión.

Ctrl+C corta el acceso, pero la app sigue corriendo. Para volver a entrar:

```bash
kubectl port-forward -n ingress-nginx service/ingress-nginx-controller 8081:80
```

Para borrar todo: `kubectl delete namespace prueba-2`. Después de cambiar el código, hay que correr el script de nuevo y reiniciar los pods con `kubectl rollout restart deployment -n prueba-2`.

## Por qué esta estructura

| Archivo | Qué tiene |
| --- | --- |
| [`db.yaml`](db.yaml) | PostgreSQL: Deployment, Service y el volumen de datos |
| [`backend.yaml`](backend.yaml) | Django: Deployment y Service |
| [`frontend.yaml`](frontend.yaml) | nginx con React: Deployment y Service |
| [`ingress.yaml`](ingress.yaml) | La única entrada: `/api` al backend y el resto al frontend |
| [`deploy.sh`](deploy.sh) | Prepara las imágenes y el Secret, y aplica todo |

- **Un archivo por servicio:** son los mismos tres servicios del compose. Para cambiar uno, se abre un solo archivo.
- **Namespace propio:** separa la app de los ambientes de la Prueba 3, que corren en el mismo minikube, y permite borrarla con un comando.
- **Lo mismo que en el compose, con piezas de Kubernetes:** el Ingress reemplaza al nginx como proxy de `/api`; un init container que espera a la base, a `depends_on`; los readinessProbe, a los healthchecks; y un PersistentVolumeClaim, al volumen.

## Variables de entorno y secretos

- **En local:** `deploy.sh` crea el Secret con el mismo `.env` del compose, que no se sube al repositorio. Los valores fijos, como `DEBUG` y `SQL_HOST`, están en los manifests.
- **En un ambiente real:**
  - La configuración que no es secreta, en un ConfigMap versionado junto con los manifests.
  - Las claves, en un gestor como AWS Secrets Manager. External Secrets Operator las copia al cluster como Secrets, así nunca pasan por el repositorio ni por el pipeline.
  - Permisos (RBAC) para que solo quien lo necesita pueda leer los Secrets.
  - La base, fuera del cluster, en un servicio administrado como RDS o Aurora, como en la Prueba 1.
