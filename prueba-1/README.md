# Prueba 1: Diagrama de red en AWS

![Diagrama de red: CloudFront, ALB, ECS Fargate, Aurora y DynamoDB en dos zonas de disponibilidad](diagrama.png)

El diagrama se edita con draw.io: [`diagrama.drawio`](diagrama.drawio).

## Supuestos

- El frontend es una aplicación de una sola página (SPA), como el React de la Prueba 2.
- Los dos microservicios externos son de terceros y se usan por internet, con HTTPS.
- Equipo de desarrollo pequeño, se priorizan alternativas Serverless para reducir trabajo de mantenimiento y escalado de la infraestructura.

## Arquitectura

CloudFront es la única entrada: sirve el frontend desde S3 y reenvía `/api/*` a un Application Load Balancer (ALB). El ALB reparte los pedidos entre los contenedores del backend, que corren en ECS Fargate y usan Aurora PostgreSQL y DynamoDB.

La VPC ocupa dos zonas de disponibilidad, con tres subredes en cada una:

- **Pública:** el ALB y un NAT Gateway, lo único con IP pública.
- **Privada para el backend:** los contenedores, que salen a internet por el NAT Gateway de su zona.
- **Privada para datos:** Aurora, sin salida a internet.

Cada capa acepta tráfico solo de la anterior: el ALB, de las IP de CloudFront; el backend, del ALB; Aurora, del backend. El bucket de S3 es privado y solo CloudFront puede leerlo. DynamoDB está fuera de la VPC, y el backend llega a ella por un endpoint, sin salir a internet.

## Cómo se cumple cada requisito

| Requisito | Cómo se cumple |
| --- | --- |
| Cargas variables | CloudFront responde el frontend desde su caché, ECS agrega o quita contenedores según la CPU, y Aurora Serverless v2 y DynamoDB on-demand ajustan su capacidad solos. |
| Alta disponibilidad | Todo lo que está en la VPC se repite en dos zonas: si se cae una, el ALB manda los pedidos a la otra y Aurora convierte la réplica en principal. AWS ya distribuye Route 53, CloudFront, S3 y DynamoDB en varias ubicaciones. |
| Frontend en JavaScript | Archivos estáticos en S3, distribuidos por CloudFront, sin servidores propios. |
| Base relacional y no relacional | Aurora PostgreSQL para datos con relaciones y transacciones (usuarios, pedidos). DynamoDB para datos que se buscan por clave y crecen mucho (sesiones, eventos). |
| Dos microservicios externos | El backend los llama por el NAT Gateway de su zona, siempre desde las mismas dos IP, que se pueden registrar si un proveedor lo exige. |
| Soluciones distribuidas | CloudFront atiende desde ubicaciones en todo el mundo, el ALB y los contenedores trabajan en dos zonas, Aurora guarda seis copias de los datos en tres zonas y DynamoDB los reparte entre muchos servidores. |

## Por qué estos servicios

- **ECS Fargate:** corre contenedores sin administrar servidores ni Kubernetes. EKS convendría con muchos servicios o con un equipo que ya opere Kubernetes.
- **Aurora PostgreSQL:** el mismo motor que la Prueba 2. Uso Serverless v2 porque la carga varía; si fuera estable, instancias fijas saldrían más baratas.
- **DynamoDB:** no hay servidores que dimensionar ni administrar.
- **CloudFront delante de todo:** el frontend y la API comparten dominio, así que no hace falta CORS. Cumple el papel de nginx en la Prueba 2, pero cerca de cada usuario.
- **Dos zonas, con un NAT Gateway en cada una:** alcanzan para tolerar la caída de una zona, y la otra no pierde la salida a internet.

## Qué agregaría si crece

- Una caché (ElastiCache), si la base se vuelve el cuello de botella.
- Una cola (SQS), si un microservicio externo es lento o falla seguido, para no hacer esperar al usuario.

Los logs y alarmas (CloudWatch) y las claves (Secrets Manager) no están en el diagrama porque no cambian la red.

## Costo

Unos USD 400 por mes. El desglose, los supuestos y qué cambiaría con un presupuesto 30% menor o con el doble de tráfico están en [`costos.md`](costos.md).
