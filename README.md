
# Evaluación técnica - Craftech

Devops Interview - Prueba Técnica
Importante: la prueba técnica completa debe entregarse en un único repositorio.

## Desafíos opcionales

Cada  prueba  incluye  una  sección  de  "desafío  adicional"  con  una  actividad  de  mayor
complejidad.  Los mismos son optativos en caso de estar postulándote para un puesto
junior/trainee. Es una buena forma de mostrar curiosidad e iniciativa, pero no completarlos
no  penaliza  la  evaluación.  En  caso  de  postularte  para  un  puesto  Semi  Senior,  los
mismos son requeridos.

## Uso de IA

El uso de herramientas de IA está permitido y no penaliza la evaluación. Sin embargo, si las
utilizás,  es  obligatorio  detallar  en  el  README  cómo  fueron  empleadas.  Se  espera  que
describas:

- Los prompts utilizados (o una síntesis de los mismos si fueron iterativos)
- Las herramientas o skills usadas (GitHub Copilot, Claude, ChatGPT, Cursor, etc.)
- Los MCPs utilizados, en caso de haberlos empleado
- Los conceptos subyacentes que se están aplicando.

El  objetivo  no  es  evaluar  si  usás  IA,  sino  entender  el  criterio  con  el  que  la  aplicás:  qué
delegás, qué revisás y qué decidís vos.

## Prueba 1 — Diagrama de Red

### Consigna

Producir  un  diagrama  de  red  de  una  aplicación  web  en  GCP  o  AWS  y  escribir  una
descripción de texto de entre media y una página explicando las elecciones realizadas y la
arquitectura  propuesta.  Se  puede  utilizar  cualquier  herramienta  de  diagramación
(LucidChart, draw.io, Excalidraw, etc.).

### Requisitos del diseño

La arquitectura debe soportar:

- Cargas variables
- Alta disponibilidad (HA)
- Frontend en JavaScript
- Backend con una base de datos relacional y una no relacional
- El backend consume 2 microservicios externos
- El diagrama debe hacer uso de soluciones distribuidas.

### Entregables

- Diagrama de red (imagen o link al diagrama)
- Descripción escrita (entre media y una página) explicando:
    - Las decisiones de arquitectura tomadas
    - Por qué se eligieron los servicios utilizados
    - Cómo se satisface cada uno de los requisitos listados arriba

### Desafío adicional

Usando  la  calculadora  de  precios  de  AWS  estimá  el  costo  mensual  de  la  arquitectura
propuesta. Se espera:

- Un desglose por servicio con los valores estimados
- Una  breve  justificación  de  los  parámetros  elegidos  (región,  tamaño  de  instancias, tráfico estimado, etc.)
- Al  menos  un  trade-off  analizado:  ¿Qué cambiarías  si  el  presupuesto  fuera  un 30% menor? ¿Y si el tráfico se duplicara?

El objetivo no es dar un número exacto, sino demostrar que se puede razonar sobre costo y
arquitectura al mismo tiempo.

## Prueba 2 — Deployment Django + React.js

### Consigna

Elaborar  el  deployment  dockerizado  de  la  aplicación  contenida  en  prueba-2/: backend en
Django  y  frontend  en  React.js.  Todos  los  servicios  deben  desplegarse  con  un  único
docker-compose.

### Requisitos

- Crear los Dockerfiles necesarios para el backend y el frontend
- Definir un docker-compose.yml que levante todos los servicios juntos
- Justicar  la  forma  en  que  se  elaboró  el  deployment  (uso  de  supervisor,  scripts, docker-compose, kubernetes, etc.)

### Estructura del proyecto

prueba-2/
├── backend/ # Aplicación Django
└── frontend/ # Aplicación React.js

### Entregables

- Dockerfile del backend
- Dockerfile del frontend
- docker-compose.yml en la raíz de prueba-2/
- Sección en este README.md con:
    - Instrucciones detalladas para compilar y levantar la aplicación en local
    - Instrucciones para desplegarla en la nube (AWS o GCP)
    - Justicación de las decisiones tomadas

### Desafío adicional

En  lugar  de  (o  además  de)  docker-compose,  desplegá  la  aplicación  en  un  cluster  de
Kubernetes local usando kind o minikube. Se espera:

- Manifests de Kubernetes para cada servicio: Deployment, Service e Ingress
- El cluster debe poder levantarse siguiendo las instrucciones del README sin pasos manuales adicionales
- Explicar  brevemente  por  qué  elegiste  esa  estructura  de  manifests  y  cómo manejarías las variables de entorno y secretos en un ambiente real

No  es  necesario  usar  Helm  ni  implementar  autoscaling;  alcanza  con  que  la  aplicación
funcione y esté correctamente organizada.

## Prueba 3 — CI/CD con nginx

### Consigna

Dockerizar  un  nginx  con  el  index.html  por  defecto.  Elaborar  un  pipeline  que,  ante  cada
cambio en el index.html, “buildee” la nueva imagen y la actualice en la plataforma elegida.

### Requisitos

- Crear un Dockerfile para el nginx con su index.html
- Implementar un pipeline de CI/CD que:
    - Se dispare automáticamente ante cambios en el index.html
    - Buildee la nueva imagen Docker
    - Actualice el servicio en la plataforma elegida

Plataformas de deploy sugeridas: docker-compose, Docker Swarm, Kubernetes

Herramientas de CI/CD sugeridas: CircleCI, GitLab CI, GitHub Actions, Bitbucket Pipelines

### Entregables

- Dockerfile del nginx
- Archivo de configuración del pipeline (.github/workflows/, .gitlab-ci.yml, etc.)
- Sección en este README.md con:
    - Explicación del pipeline implementado
    - Justificación de las herramientas y plataforma elegidas
    - Instrucciones para replicar el entorno

### Desafío adicional

Extendé  el  pipeline  de  la  consigna  base  para  que  soporte  múltiples  ambientes  y  una
estrategia de deploy más robusta. Los puntos a resolver son:

#### Ambientes diferenciados

- El  pipeline  debe  deployar  a  staging  cuando  se  hace push a main y a production cuando se crea un tag de release.
- Cada ambiente debe correr su propio contenedor de forma independiente.

#### Versionado de imágenes

- Las  imágenes  deben  taggearse  con  un  identificador  único  por  build  (commit  SHA,
número de versión, etc.).
- No se debe usar latest como único tag en ningún ambiente.

#### Rollback

- Describí  o  implementá cómo volver a la versión anterior si un deploy falla o genera un error en producción.

Podés resolver cada punto con código, con un diagrama o con una descripción escrita. No
hay  una  única  respuesta correcta; lo que se evalúa es el criterio para tomar decisiones en
un flujo de deploy real.

# Documentacion de soluciones

## Prueba 1: Diagrama de red en AWS

El diagrama, su descripción y la estimación de costo están en [`prueba-1/`](prueba-1/README.md).

## Prueba 2: Django + React con Docker Compose

```
navegador ──:8080──> frontend (nginx + React) ──/api──> backend (Django) ──> db (PostgreSQL)
```

### Levantar la aplicación en local

Solo hace falta Docker con Compose. La primera compilación tarda unos minutos.

```bash
cd prueba-2
cp .env.example .env
docker compose up -d --build --wait
```

Abrir <http://localhost:8080>, crear un usuario en **Sign UP** e iniciar sesión.

```bash
docker compose exec backend python manage.py test   # tests de la app
docker compose logs -f                              # logs
docker compose down                                 # apagar; los datos se conservan (con -v se borran)
```

### Desplegarla en AWS

1. Crear una EC2 `t3.small` con Ubuntu 24.04 y 20 GB de disco. Compilar React usa cerca de 1,3 GB de memoria, por eso no alcanza una `micro`.
2. En el security group, abrir el puerto 22 solo para la IP propia y el 8080 para todos.
3. Conectarse por SSH y ejecutar:

```bash
curl -fsSL https://get.docker.com | sudo sh
git clone https://github.com/JerePasolli/devops-interview-craftech.git
cd devops-interview-craftech/prueba-2
cp .env.example .env
nano .env   # poner claves nuevas y agregar la IP pública a DJANGO_ALLOWED_HOSTS
sudo docker compose up -d --build --wait
```

4. Abrir `http://IP-PUBLICA:8080`.

Es un despliegue de demostración.

### Decisiones

- **Docker Compose:** son tres servicios en una sola máquina. Un archivo los define y los healthchecks ordenan el arranque: base, backend, frontend.
- **nginx como única entrada:** sirve React y reenvía `/api` al backend. Ni la base ni el backend quedan expuestos.
- **Script de arranque mínimo:** aplica las migraciones y lanza gunicorn. Con varias réplicas del backend, movería las migraciones a un paso aparte para que no corran a la vez.
- **Imágenes en dos etapas:** gcc y Node se usan para compilar y no llegan a la imagen final. El backend corre sin root.
- **Configuración por variables:** las claves van en `.env`, que no se sube al repositorio.
- **Chequeo en cada PR:** GitHub Actions revisa los Dockerfiles con hadolint, valida el compose, construye las imágenes, corre los tests del backend y valida la configuración de nginx. Usa un runner propio, que conserva la caché de Docker y no recompila lo que no cambió.
- **Versiones:** Python 3.10 es la última que soporta Django 4.0. Uso Node 22 porque el `npm ci` de Node 24 rechaza el `package-lock.json` de la app, al que le falta una dependencia opcional de macOS.

### Cambios en la aplicación

| Archivo | Cambio | Motivo |
|---|---|---|
| `frontend/src/config/constant.js` | La URL de la API sale de una variable | Estaba fija en `localhost:8000`: en un servidor, cada visitante buscaría la API en su propia computadora |
| `backend/entrypoint.sh` | Solo migra y lanza gunicorn | Borraba la base en cada arranque, cargaba un usuario de prueba y usaba el servidor de desarrollo |
| `backend/core/urls.py` | Nuevo endpoint `/api/health` | Permite saber si la app responde |
| `backend/requirements.txt` | Agrega gunicorn | Servidor apto para producción |
| `backend/docker-compose.yml` y `.env.postgres` | Eliminados | Los reemplazan el compose único y `.env.example` |

### Problemas encontrados

No los corregí porque son decisiones del equipo de desarrollo, pero los reportaría:

- **Login con error 500:** cuando vence el token (7 días), el login crea una segunda sesión y, desde el siguiente intento, ese usuario recibe un 500. También pasa si se cambia `SECRET_KEY` con sesiones guardadas. Está en `backend/api/authentication/serializers/login.py`. Antes no se notaba porque la base se borraba en cada arranque.
- **Versiones sin soporte:** Django 4.0 (desde abril de 2023) y Python 3.10 (desde octubre de 2026) ya no reciben parches de seguridad. Convendría actualizar.

### Desafío adicional: Kubernetes

La misma app corre en minikube con `./k8s/deploy.sh`. Las instrucciones, la estructura de los manifests y el manejo de secretos están en [`prueba-2/k8s/`](prueba-2/k8s/README.md).

## Prueba 3: CI/CD con nginx

```
push a main ──> construir la imagen ──> publicarla con el SHA ──> deploy en staging
tag v1.0.0  ──> ponerle la versión a esa misma imagen ──────────> deploy en production
```

### Cómo funciona el pipeline

Está en [`.github/workflows/prueba-3.yml`](.github/workflows/prueba-3.yml).

1. **Push a `main` con cambios en `prueba-3/`** (por ejemplo, en `index.html`): GitHub construye la imagen, la publica en su registry con el SHA del commit y la despliega en staging.
2. **Tag de release (`v1.0.0`):** no se vuelve a construir. La imagen que ya pasó por staging recibe el número de versión y se despliega en production.

El deploy lo hace [`deploy.sh`](prueba-3/deploy.sh): aplica el manifest de Kubernetes, espera a que la versión nueva responda y, si falla, vuelve a la anterior.

### Ambientes, versiones y rollback

- **Ambientes:** cada uno es un namespace con sus propios contenedores.
- **Versiones:** el SHA del commit en staging y el número de versión en production. Nunca se usa `latest`.
- **Rollback automático:** si la versión nueva no responde en 90 segundos, se ejecuta `kubectl rollout undo` y el pipeline queda en rojo. Mientras tanto sigue atendiendo la versión anterior.
- **Dos réplicas:** si se cae el contenedor de una, la otra sigue atendiendo mientras Kubernetes lo reinicia, lo que tarda cerca de un segundo. Como minikube tiene un solo nodo, las réplicas no cubren la caída del nodo; en un cluster real las repartiría entre nodos.

### Herramientas

- **GitHub Actions:** el código ya está en GitHub y no hay que guardar credenciales para publicar ni para descargar la imagen, se usan las de la instancia del actions.
- **Kubernetes:** permite actualizar sin cortes y volver atrás. Es demasiado para una página estática, pero acá nginx representa un servicio real. Con minikube corre en local y sin costo para esta prueba.
- **Runner propio:** GitHub no puede entrar a mi máquina, así que un runner instalado en ella busca los trabajos y ejecuta el deploy. La imagen se construye en los servidores de GitHub.
- **Imagen privada:** en cada deploy, el job le pasa a Kubernetes su propio token, que solo puede leer paquetes y vence al terminar. Así no hace falta hacer público el paquete y no queda ninguna credencial válida en el cluster.
- **Seguridad del runner:** Un PR ajeno podría ejecutar código en la máquina. Por eso los PR de personas externas requieren aprobación y el runner se prende solo para las pruebas.

### Replicar el entorno

Hace falta Linux con Docker, minikube y kubectl.

1. Hacer un fork, habilitar Actions y cambiar `IMAGE` en el workflow por el usuario propio, en minúsculas.
2. En **Settings → Actions → General**, elegir *Require approval for all external contributors*.
3. En **Settings → Actions → Runners**, agregar un runner y dejarlo corriendo con `./run.sh`.
4. Crear el cluster con `minikube start`.
5. Cambiar `prueba-3/index.html`, hacer push a `main` y abrir staging:
   ```bash
   minikube service web -n staging
   ```
6. Publicar ese mismo commit en producción:
   ```bash
   git tag v1.0.0
   git push origin v1.0.0
   minikube service web -n production
   ```

## Uso de IA

### Herramientas, skills y MCPs

- **Herramienta principal:** Claude Code (modelo `Claude Opus 5.5`) en VS Code, a lo largo de tres sesiones sobre este repositorio (una sesión principal para planificar y resolver las tres pruebas y dos sesiones breves de consulta puntual sobre `.gitkeep` y `systemd --user` para `minikube`).
- **Skills utilizadas:** `engineering:system-design` en la Prueba 1, para estructurar el diseño de red en requisitos, componentes, escalado y trade-offs. No se utilizaron otras skills.
- **MCPs utilizados:** ninguno. Para validar documentación oficial de AWS y GitHub y descargar tarifas de referencia (AWS Price List API) se usaron únicamente consultas web y comandos locales.

### Forma de trabajo y criterio general

Desde el primer prompt definí tres reglas de trabajo para usar la IA como apoyo sin perder el control técnico de la entrega:

1. **Control manual de Git:** la IA tenía prohibido ejecutar `git commit` o `git push`. Cada archivo fue revisado antes de commitear, armar las ramas, abrir las PRs y crear los tags.
2. **Simplicidad defendible:** ante cada alternativa se priorizó la opción más simple y clara que pudiera entender, probar y defender con mis palabras en la entrevista.
3. **Verificación práctica y aprendizaje:** además de generar archivos o scripts, usé la IA para pedir explicaciones puntuales de lo que no tenía claro, cuestionar opciones más caras o menos seguras y contrastar resultados manualmente (pruebas locales, calculadora oficial de AWS y corrida real de pipelines).

### Planificación inicial y entorno local

- **Prompts utilizados (síntesis):**
  - Planteo de las tres consignas orientado a un perfil Trainee/Junior.
  - Consulta sobre herramientas a instalar en local y sobre la complejidad de Docker Swarm (que no había usado) frente a Kubernetes.
  - Consultas puntuales de entorno:  Cómo iniciar `minikube` con `systemd --user` (incluyendo por qué corresponde un servicio de usuario y no de sistema).
- **Qué delegué:** relevamiento inicial del código de la app de la Prueba 2 para detectar incompatibilidades antes de dockerizar, listado de comandos de instalación y borrador del unit de `systemd`.
- **Qué revisé y qué decidí:**
  - Elegí **Kubernetes con `minikube`** en lugar de Docker Swarm porque ya conocía Kubernetes y quería evitar sumar una tecnología que no dominaba.
  - Descarté crear una cuenta de AWS para la Prueba 3 y también descarté usar `floci` tras consultar su alcance: como nada de lo ejecutado invoca APIs de AWS, habría agregado complejidad sin aportar valor.
  - Instalé el entorno y configuré manualmente el runner self-hosted de GitHub Actions en mi máquina con aprobación requerida para contribuidores externos.

### Prueba 1: Diagrama de red en AWS y estimación de costos

- **Prompts utilizados (síntesis):**
  - Pedido de resolver primero la consigna base en una rama dedicada (`feat/prueba-1`), dejando el desafío de costos para un paso posterior. En este paso se invocó la skill `engineering:system-design`.
  - Pedido de incorporar el desafío adicional de costos y trade-offs (`-30%` de presupuesto y tráfico `2x`).
  - Cuestionamiento del costo principal: *"¿qué alternativa hay a Aurora?"*, comparando costos y trade-offs frente a RDS for PostgreSQL Multi-AZ.
  - Iteraciones al cargar manualmente la estimación en la **AWS Pricing Calculator**: consultas sobre campos específicos (`Data transfer out to origin` en CloudFront, `Site-to-Site VPN` en VPC, NAT Gateway zonal vs. regional) y revisión de links compartidos de mi estimación al detectar que Aurora no coincidía con el cálculo esperado.
- **Qué delegué:** propuesta inicial de arquitectura con `engineering:system-design`, generación del diagrama editable ([`diagrama.drawio`](prueba-1/diagrama.drawio)) y exportación a PNG, cálculo de referencia con precios de la AWS Price List API (incluidos Savings Plans), armado de la guía de estudio local y depuración de las discrepancias en mis links de la calculadora de AWS.
- **Qué revisé y qué decidí:**
  - Revisé el diagrama y lo retoqué manualmente; ajusté [`prueba-1/README.md`](prueba-1/README.md) agregando explícitamente el supuesto de equipo pequeño que justifica priorizar servicios serverless.
  - Comparé RDS PostgreSQL Multi-AZ contra Aurora Serverless v2 y decidí mantener Aurora por el escalado automático ante cargas variables y el failover más rápido.
  - Cargué manualmente todos los servicios en `calculator.aws` para contrastar el cálculo de la IA y publicar un link real; ese contraste detectó dos errores de configuración en mi carga (había quedado seleccionado *Serverless v1* en vez de *v2* y luego *RDS Proxy* activado, que el diseño no usa), que corregí hasta cuadrar los números.
  - Reescribí tramos de [`prueba-1/costos.md`](prueba-1/costos.md) con mi propio criterio: descarté la comparativa con São Paulo que había propuesto la IA, reemplacé su tabla de recortes para `-30%` por mi propia síntesis (Savings Plans + evaluación de quitar la réplica de Aurora asumiendo la pérdida de HA) y agregué la opción de caché elástico ante tráfico duplicado.
- **Conceptos subyacentes aplicados:** VPC y bloques CIDR, subredes públicas y privadas, tablas de ruteo, Internet Gateway, NAT Gateway (zonal y regional) con Elastic IP, VPC Gateway Endpoint para DynamoDB, Security Groups encadenados vs. NACLs, CDN con Origin Access Control (CloudFront + S3), balanceo de capa 7 (ALB), contenedores administrados (ECS Fargate + Auto Scaling por target tracking), alta disponibilidad Multi-AZ y failover (Aurora Serverless v2), NoSQL on-demand (DynamoDB), costos fijos vs. variables y Savings Plans.

### Prueba 2: Deployment Django + React (Docker Compose, CI y Kubernetes)

- **Prompts utilizados (síntesis):**
  - Armado de Dockerfiles multi-stage y `docker-compose.yml` único en la rama `feat/prueba-2`.
  - Consultas puntuales sobre `gunicorn`, el rol de [`entrypoint.sh`](prueba-2/backend/entrypoint.sh) frente al `Dockerfile` y qué hace `python manage.py migrate --noinput`.
  - Pedido de crear un workflow de GitHub Actions ([`.github/workflows/prueba-2.yml`](.github/workflows/prueba-2.yml)) para validar PRs hacia `main` con `hadolint`, `docker compose config` y build de imágenes; luego pedí sumar la corrida de tests del backend y mover el job al runner self-hosted.
  - Pedido de resolver el desafío adicional en Kubernetes ([`prueba-2/k8s/`](prueba-2/k8s/README.md)) con `Deployment`, `Service`, `Ingress` y script [`deploy.sh`](prueba-2/k8s/deploy.sh).
  - Diagnóstico de un fallo real en el check de la PR #6 (`container prueba-2-ci-db-1 is unhealthy`), pasando el log fallido de GitHub Actions para investigar la causa y corregir los healthchecks.
- **Qué delegué:** análisis inicial del código de la app (detectando `localhost:8000` fijo, borrado de base en `entrypoint.sh`, `npm ci` incompatible con Node 24 y el bug 500 de login), redacción de los Dockerfiles, `nginx.conf`, [`docker-compose.yml`](prueba-2/docker-compose.yml), workflow de PR, manifests de Kubernetes y reproducción del fallo de CI simulando una base lenta.
- **Qué revisé y qué decidí:**
  - Evalué ambas estrategias (no tocar la app vs. cambios mínimos) y decidí conservar los cambios mínimos por robustez y prolijidad, documentando aparte los bugs propios de la app en lugar de corregir código de negocio.
  - Decidí sumar el chequeo automático en PRs (incluyendo `hadolint` y los 4 tests del backend) y correrlo en mi runner self-hosted para aprovechar la caché de Docker, aislando el proyecto con `COMPOSE_PROJECT_NAME` y limpieza con `if: always()`.
  - Decidí separar los commits de código de los cambios de documentación (moviendo la revisión final del README a la rama `docs/readme`) y simplifiqué [`prueba-2/k8s/README.md`](prueba-2/k8s/README.md).
  - Revisé el diagnóstico del fallo intermitente en la PR #6 (que se reprodujo al demorar el arranque de PostgreSQL) y aprobé/commiteé el agregado de `start_period: 30s` en los healthchecks de `db` y `backend`, verificando luego la corrida en verde en GitHub Actions.
- **Conceptos subyacentes aplicados:** imágenes Docker multi-stage, usuario non-root, separación entre build time (`Dockerfile`) y runtime (`entrypoint.sh`), migraciones de base de datos, servidor WSGI (`gunicorn`), reverse proxy (`nginx` y Kubernetes `Ingress`), healthchecks (`pg_isready`, `/api/health`, `start_period`, `readinessProbe`), orden de arranque (`depends_on` y `initContainer`), persistencia con volúmenes y `PersistentVolumeClaim`, manejo de secretos (`.env` local, Secrets de Kubernetes y patrón External Secrets / Secrets Manager en producción), linting de Dockerfiles (`hadolint`) e integración continua en PRs.

### Prueba 3: CI/CD con nginx y Kubernetes

- **Prompts utilizados (síntesis):**
  - Creación de la Prueba 3 en una rama aparte (`feat/prueba-3`) integrando el desafío adicional (staging en `main`, production en tags `v*`, versionado inmutable y rollback) sobre `minikube` y el runner self-hosted.
  - Consultas para entender a fondo el flujo del pipeline ([`.github/workflows/prueba-3.yml`](.github/workflows/prueba-3.yml)): por qué `build` y `release` corren en GitHub y `staging`/`production` en el runner local, si hacía falta configurar secretos en GitHub, y cómo interactúan `deploy.sh`, `kubectl`, `~/.kube/config` y `minikube`.
  - Consulta sobre protecciones recomendadas para PRs hacia `main`, qué hace el job `check` y cómo afecta un branch ruleset de `main` a la creación y push de tags de release desde terminal.
  - Consulta de mejora de seguridad: *"¿no hay otra opción para no hacer público el paquete en GHCR, quizá con credenciales?"* (PR #3).
  - Consulta de disponibilidad tras completar el primer ciclo completo: *"¿no convendría poner más réplicas en el Deployment para acercarlo a una app real?"* (PR #4).
  - Verificación final de visibilidad pública del repositorio y del contenido expuesto antes de compartir el link.
- **Qué delegué:** armado inicial de `Dockerfile`, [`k8s.yaml`](prueba-3/k8s.yaml), [`deploy.sh`](prueba-3/deploy.sh) y `.github/workflows/prueba-3.yml`, validación con `shellcheck`/`actionlint`, implementación del Secret `docker-registry` efímero y ensayos en namespaces temporales para medir cortes con `preStop` y con 1 vs. 2 réplicas.
- **Qué revisé y qué decidí:**
  - Impulsé y decidí mantener **privada** la imagen en GHCR usando el `GITHUB_TOKEN` efímero del propio job de deploy como `imagePullSecrets`, evitando dejar credenciales permanentes en el cluster o exponer el paquete.
  - Impulsé y decidí pasar a **2 réplicas** en ambos ambientes tras revisar las mediciones de caída de contenedor (entendiendo que en un cluster single-node como `minikube` no cubre la caída del nodo).
  - Configuré personalmente el *branch ruleset* en `main`, gestioné las PRs (#2, #3 y #4), ejecuté los merges y creé/pusheé los tags (`v0.1.0` y `v0.1.1`) verificando los despliegues reales en los namespaces `staging` y `production`.
- **Conceptos subyacentes aplicados:** pipelines de CI/CD en GitHub Actions, separación de jobs entre runners cloud y self-hosted, registro privado de imágenes (GHCR) e `imagePullSecrets` con tokens efímeros, promoción del mismo artefacto entre ambientes sin reconstruir (tag por SHA en staging y versión semántica en production, evitando `latest`), aislamiento por namespaces, actualizaciones sin cortes (`readinessProbe` + `lifecycle.preStop`), rollback automático (`kubectl rollout status` + `kubectl rollout undo`), alta disponibilidad con réplicas y gobernanza de ramas (`branch rulesets`).
