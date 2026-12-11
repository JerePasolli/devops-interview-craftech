# Prueba 1: Costo mensual estimado

Costo de la arquitectura del [diagrama](README.md) con los precios de lista de AWS de diciembre de 2026: **unos USD 400 por mes**.

## Supuestos

- **Región:** us-east-1, una de las más baratas.
- **Usuarios:** casi todos en Argentina, así que CloudFront cobra la tarifa de Sudamérica.
- **Tráfico:** 10.000 visitas por día (300.000 por mes). Cada visita pide unos 15 archivos del frontend (1 MB en total) y hace 30 llamadas a la API de unos 5 KB.
- **Backend:** tareas de 0,5 vCPU y 1 GB de memoria. Siempre hay dos, y en las horas pico suben a tres o cuatro: 2,3 en promedio.
- **Aurora:** el writer y la réplica van de 0,5 ACU, el mínimo configurado, a lo que pida la carga: 1 ACU en promedio cada uno (1 ACU son unos 2 GB de memoria). La réplica copia el tamaño del writer para poder reemplazarlo sin perder rendimiento.
- **Precios:** on-demand, sin descuentos ni capa gratuita (la de CloudFront, 1 TB y 10 millones de pedidos por mes, bajaría unos USD 60), con meses de 730 horas.

## Desglose

| Servicio | Qué se cobra | USD/mes |
| --- | --- | --- |
| Aurora PostgreSQL | 2 instancias a 1 ACU, 20 GB y 20 millones de operaciones de E/S | 181 |
| CloudFront | 345 GB y 13,5 millones de pedidos | 68 |
| NAT Gateway | 2 NAT todo el mes y 50 GB (microservicios externos, imágenes y logs) | 68 |
| ECS Fargate | 2,3 tareas en promedio | 41 |
| ALB | Todo el mes, con poco uso (0,25 LCU) | 18 |
| IP públicas | 4: dos del ALB y dos de los NAT | 15 |
| DynamoDB | 3 millones de escrituras, 9 millones de lecturas y 5 GB | 4 |
| Otros | Logs (CloudWatch), claves (Secrets Manager), imágenes (ECR) y transferencia de datos | 5 |
| Route 53 | 1 zona; las consultas que apuntan a CloudFront son gratis | menos de 1 |
| S3 | 1 GB y los pedidos que CloudFront no tiene en caché | menos de 1 |
| **Total** | | **401** |

Aurora es casi la mitad. Y más de la mitad del total, unos USD 220, se paga aunque no haya usuarios: los NAT, el ALB, las IP públicas y la capacidad mínima de Fargate y Aurora. Es el precio de tener todo repetido en dos zonas y siempre prendido.

## Si el presupuesto fuera un 30% menor

Hay que bajar unos USD 120. Se podrían utilizar Saving Plans para los servicios que estan siempre encendidos, como Fargate y Aurora, y quitarlre la réplica a Aurora, ya que eso es uno de los mayores costos. Obviamente esto hace que se pierda la alta disponibilidad asi que hay que analizarlo.


## Si el tráfico se duplicara

El costo subiría a unos USD 700 (+75%): las horas del ALB y de los NAT y las IP públicas no dependen del tráfico. Cada 1.000 visitas costarían USD 1,17 en lugar de 1,34. Este número supone el peor caso: que Fargate y Aurora necesiten el doble de capacidad.

La arquitectura no cambia, porque todo escala solo. Lo que sí haría:

- Mandar las lecturas a la réplica de Aurora, que ya está prendida, para que el writer no tenga que crecer al doble.
- Guardar en la caché de CloudFront las respuestas de la API que cambian poco, para que no lleguen al backend.
- Comprar Savings Plans cuando el uso se estabilice: Aurora pasa a ser más de la mitad del costo y con un Savings Plan cuesta hasta 35% menos.
- Se puede plantear alguna alternativa de caché elástico para quitar carga a Aurora y mejorar el rendimiento para el usuario.

## Link a calculadora de Amazon

https://calculator.aws/#/estimate?id=dc547d38bad7b8b45be49561800a7dd89b79a734