# Informe Breve - Laboratorio 2

## Datos generales

- Curso: Analisis y Diseno de Arquitecturas de Sistemas
- Laboratorio: Infraestructura en Alta Disponibilidad con NGINX usando AWS CloudFormation
- Stack: `InfraAltaDispClase`
- Region: `us-east-2`
- KeyPair: `LlavesAWSMag`
- Tipo de instancia usado: `t3.micro`

## Evidencias requeridas

1. Captura de la pila en estado `CREATE_COMPLETE`.
2. Captura de las dos instancias EC2 activas en zonas de disponibilidad distintas.
3. Captura del sitio web accedido por el DNS del Load Balancer.
4. Captura de CloudFormation Designer mostrando todos los recursos.
5. URL del repositorio en GitHub.

## DNS del Load Balancer

- `InfraA-Appli-DztJAJncl1mc-90038907.us-east-2.elb.amazonaws.com`

## URL del repositorio

- `https://github.com/Jpanaza1906/laboratorio2-aws-cloudformation-ha`

## Resultado de la verificacion

- Pila desplegada en estado `CREATE_COMPLETE`.
- Instancias activas:
  - `i-0cda27ece7dec644d` en `us-east-2a`
  - `i-0cdc63e829d31474e` en `us-east-2b`
- Respuesta del Load Balancer: `HTTP/1.1 200 OK`
- Prueba de alta disponibilidad completada satisfactoriamente al detener una instancia y mantener el sitio accesible.

## Comentario breve: que aprendi

En este laboratorio aprendi a modelar infraestructura como codigo con AWS CloudFormation para desplegar componentes de red, computo y balanceo en una sola plantilla. Tambien verifique como un Application Load Balancer mantiene la disponibilidad del servicio cuando una instancia falla. Finalmente, comprobe que `UserData` permite automatizar la configuracion inicial de servidores NGINX y acelerar el aprovisionamiento.
