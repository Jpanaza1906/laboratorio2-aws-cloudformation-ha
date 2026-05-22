#!/usr/bin/env bash
set -euo pipefail

STACK_NAME="${1:-InfraAltaDispClase}"
REGION="${AWS_REGION:-us-east-1}"

LB_DNS="$(aws cloudformation describe-stacks \
  --region "${REGION}" \
  --stack-name "${STACK_NAME}" \
  --query "Stacks[0].Outputs[?OutputKey=='LoadBalancerDNS'].OutputValue" \
  --output text)"

INSTANCE_IDS="$(aws cloudformation describe-stacks \
  --region "${REGION}" \
  --stack-name "${STACK_NAME}" \
  --query "Stacks[0].Outputs[?starts_with(OutputKey, 'WebServer')].OutputValue" \
  --output text)"

echo "Instancias del laboratorio:"
aws ec2 describe-instances \
  --region "${REGION}" \
  --instance-ids ${INSTANCE_IDS} \
  --query 'Reservations[].Instances[].{InstanceId:InstanceId,State:State.Name,AZ:Placement.AvailabilityZone,PublicIP:PublicIpAddress,Name:Tags[?Key==`Name`]|[0].Value}' \
  --output table

echo
echo "DNS del Load Balancer:"
echo "${LB_DNS}"

echo
echo "Prueba HTTP:"
curl -I "http://${LB_DNS}"
