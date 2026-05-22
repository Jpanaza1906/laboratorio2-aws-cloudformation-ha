# Informe Breve - Laboratorio 2

## Datos generales

- Curso: Analisis y Diseno de Arquitecturas de Sistemas
- Laboratorio: Infraestructura en Alta Disponibilidad con NGINX usando AWS CloudFormation
- Stack: `InfraAltaDispClase`
- Region: `us-east-1`
- KeyPair: `LlavesAWSMag`

## Evidencias requeridas

1. Captura de la pila en estado `CREATE_COMPLETE`.
2. Captura de las dos instancias EC2 activas en zonas de disponibilidad distintas.
3. Captura del sitio web accedido por el DNS del Load Balancer.
4. Captura de CloudFormation Designer mostrando todos los recursos.
5. URL del repositorio en GitHub.

## DNS del Load Balancer

- Pendiente de completar despues del despliegue.

## URL del repositorio

- Pendiente de completar despues de publicar en GitHub.

## Comentario breve: que aprendi

En este laboratorio aprendi a modelar infraestructura como codigo con AWS CloudFormation para desplegar componentes de red, computo y balanceo en una sola plantilla. Tambien verifique como un Application Load Balancer mantiene la disponibilidad del servicio cuando una instancia falla. Finalmente, comprobe que `UserData` permite automatizar la configuracion inicial de servidores NGINX y acelerar el aprovisionamiento.
