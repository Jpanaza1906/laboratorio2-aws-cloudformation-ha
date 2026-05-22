# Laboratorio 2 - Infraestructura en Alta Disponibilidad con AWS CloudFormation

Este repositorio contiene una plantilla de AWS CloudFormation que despliega una arquitectura basica de alta disponibilidad con:

- 1 VPC
- 2 subredes publicas en distintas zonas de disponibilidad
- 2 instancias EC2 `t3.micro`
- NGINX instalado automaticamente con `UserData`
- 1 Application Load Balancer publico
- Security Groups y ruteo basico

## Archivo principal

- `infra-alta-disponibilidad.yaml`

## Parametros usados

- Nombre de la pila: `InfraAltaDispClase`
- KeyPair: `LlavesAWSMag`
- Region AWS CLI configurada: `us-east-2`

## Verificacion esperada

1. La pila debe quedar en estado `CREATE_COMPLETE`.
2. Deben existir dos instancias EC2 activas.
3. Ambas instancias deben estar en zonas de disponibilidad distintas.
4. El DNS del Load Balancer debe responder por HTTP.
5. Si una instancia se detiene, el balanceador debe seguir respondiendo con la otra.

## Nota sobre el tipo de instancia

Aunque la guia menciona `t2.micro`, AWS rechazo ese tipo en esta cuenta/región como no elegible para Free Tier. Por eso la plantilla usa `t3.micro`, que si aparece como elegible en `us-east-2`.

## Capturas que debes tomar

1. CloudFormation:
   estado `CREATE_COMPLETE` de la pila `InfraAltaDispClase`.
2. EC2:
   lista de instancias mostrando las dos instancias activas y su zona de disponibilidad.
3. Navegador:
   pagina abierta usando el DNS del Load Balancer.
4. CloudFormation Designer:
   vista completa con VPC, subnets, instancias, security groups y load balancer visibles.

## DNS del Load Balancer

- `InfraA-Appli-DztJAJncl1mc-90038907.us-east-2.elb.amazonaws.com`

## Codigo en GitHub

- `https://github.com/Jpanaza1906/laboratorio2-aws-cloudformation-ha`

## Resultado de la validacion

- La pila `InfraAltaDispClase` fue desplegada correctamente en `us-east-2`.
- Las instancias `Lab2-Nginx-A` y `Lab2-Nginx-B` quedaron activas en `us-east-2a` y `us-east-2b`.
- El Load Balancer respondio `HTTP/1.1 200 OK`.
- La prueba de alta disponibilidad fue exitosa al detener temporalmente una instancia y mantener respuesta valida desde el ALB.

## Comentario breve: que aprendi

En este laboratorio aprendi a usar AWS CloudFormation para describir infraestructura como codigo y desplegarla de forma reproducible. Tambien comprobe como un Application Load Balancer distribuye trafico entre dos instancias EC2 en distintas zonas de disponibilidad. Finalmente, vi como `UserData` permite automatizar la instalacion de NGINX y simplificar la puesta en marcha del entorno.
