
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

- **Herramienta:** Claude Code (modelo Claude Opus 5.5) en VS Code, sin MCPs. En la Prueba 1 usó la skill `engineering:system-design`, que ordena el diseño en requisitos, componentes, escala y trade-offs. Para el costo bajó los precios de la lista pública de AWS (Price List API). Se contrastaron contra el cálculo manual desde la calculadora de AWS.
- **Prompts utilizados, en síntesis:**
  - Planeamiento de consignas, repaso de conceptos y tecnologías a aplicar en cada prueba.
  - Análisis de app de prueba-2 en busca de errores y optimizaciones teniendo en cuenta que se necesita dockerización. Consultas sobre dependencias y agregado de health-check para la app dockerizada.
  - Creación y revisión de script y manifiestos para trasladar prueba-2 hacia kubernetes, asesoramiento en configuraciones de deployments y services en relcion al ingress del cluster.
  - Creación y revisión de script de despliegue para kubernetes en la prueba-3.
  - Generación de diagrama de red en base a requisitos de la prueba-1. Luego se analiza y retoca manualmente, consultando alternativas y costos/beneficios de cada una.
  - Estimación de costos de infraestructura a comparar contra calculadora de AWS.
- **Conceptos aplicados:** imágenes multi-stage, proxy, healthchecks, docker-compose, kubernetes y sus recursos básicos, configuración de pipelines mediante archivos yaml, volúmenes persistentes, configuración por variables de entorno, versionado de imágenes, despliegue, rollback, CDN, subredes públicas y privadas, alta disponibilidad en varias zonas, escalado automático, costos fijos y variables y Savings Plans.
