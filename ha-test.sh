#!/usr/bin/env bash
set -euo pipefail

STACK_NAME="${1:-InfraAltaDispClase}"
REGION="${AWS_REGION:-us-east-2}"

read -r FIRST_INSTANCE SECOND_INSTANCE < <(aws cloudformation describe-stacks \
  --region "${REGION}" \
  --stack-name "${STACK_NAME}" \
  --query "Stacks[0].Outputs[?starts_with(OutputKey, 'WebServer')].OutputValue" \
  --output text)

LB_DNS="$(aws cloudformation describe-stacks \
  --region "${REGION}" \
  --stack-name "${STACK_NAME}" \
  --query "Stacks[0].Outputs[?OutputKey=='LoadBalancerDNS'].OutputValue" \
  --output text)"

echo "Deteniendo temporalmente ${FIRST_INSTANCE} para probar alta disponibilidad..."
aws ec2 stop-instances --region "${REGION}" --instance-ids "${FIRST_INSTANCE}" >/dev/null
aws ec2 wait instance-stopped --region "${REGION}" --instance-ids "${FIRST_INSTANCE}"

echo "Esperando a que el target group marque saludable la otra instancia..."
sleep 30

echo "Probando el sitio en http://${LB_DNS}"
curl -I "http://${LB_DNS}"

echo
echo "Reiniciando ${FIRST_INSTANCE}..."
aws ec2 start-instances --region "${REGION}" --instance-ids "${FIRST_INSTANCE}" >/dev/null
aws ec2 wait instance-running --region "${REGION}" --instance-ids "${FIRST_INSTANCE}"

echo "Prueba finalizada."
