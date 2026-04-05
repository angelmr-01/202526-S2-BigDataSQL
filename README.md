# Práctica 1: Consultas Federadas en Big Data

Este repositorio contiene la configuración y despliegue del entorno práctico de la asignatura, donde se ha implementado una arquitectura funcional basada en la separación de cómputo y almacenamiento para realizar consultas SQL federadas.

## Resumen del Proyecto

El objetivo principal ha sido desplegar un ecosistema local capaz de conectar múltiples fuentes de datos de formato heterogéneo bajo un único motor de análisis centralizado. Para ello, se ha configurado un clúster emulado compuesto por contenedores Docker que orquestan el flujo completo desde el almacenamiento de los datos en bruto hasta la consulta analítica final.

## Tecnologías Utilizadas

Las herramientas que forman el núcleo de esta solución son:

- **PostgreSQL**: Base de datos relacional tradicional encargada de almacenar y servir los datos estructurados.
- **MinIO**: Plataforma de almacenamiento de objetos, compatible con el estándar de Amazon S3, utilizada como Datalake principal para persistir el dataset bruto en formato columnar (Parquet).
- **Hive Metastore Service (HMS)**: Servicio independiente, apoyado en una base de datos en memoria (Derby), para gestionar de manera aislada el catálogo de metadatos. Actúa como capa de traducción entre los ficheros de MinIO y el motor analítico.
- **Trino**: Motor de consultas distribuidas utilizado como único punto de acceso analítico. Conecta los catálogos y procesa los JOINs federados cruzando la información almacenada entre MinIO y PostgreSQL simultáneamente de forma transparente.

## Instrucciones Básicas de Despliegue

La plataforma se despliega utilizando Docker Compose de manera automatizada.

1. Inicializar la infraestructura (incluyendo carga de datos automatizada a MinIO):
```sh
docker-compose up -d --build
```

2. Acceder al nodo coordinador de Trino para iniciar consultas:
```sh
docker exec -it trino trino
```

3. Detener la infraestructura destruyendo de manera segura los contenedores y volúmenes:
```sh
docker-compose down -v
```

*Nota: La explicación exhaustiva de la arquitectura, toma de decisiones y consultas SQL utilizadas para responder a preguntas de negocio se encuentran explayadas en la memoria adjunta.*
