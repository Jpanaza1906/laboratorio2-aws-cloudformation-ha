#!/usr/bin/env bash
set -euo pipefail

STACK_NAME="${1:-InfraAltaDispClase}"
KEY_NAME="${2:-LlavesAWSMag}"
TEMPLATE_FILE="${3:-infra-alta-disponibilidad.yaml}"
REGION="${AWS_REGION:-us-east-2}"

if ! command -v aws >/dev/null 2>&1; then
  echo "aws CLI no esta instalado." >&2
  exit 1
fi

echo "Validando plantilla ${TEMPLATE_FILE} en ${REGION}..."
aws cloudformation validate-template \
  --region "${REGION}" \
  --template-body "file://${TEMPLATE_FILE}" >/dev/null

if aws cloudformation describe-stacks --region "${REGION}" --stack-name "${STACK_NAME}" >/dev/null 2>&1; then
  echo "La pila ${STACK_NAME} ya existe. Ejecutando update-stack..."
  set +e
  UPDATE_OUTPUT="$(aws cloudformation update-stack \
    --region "${REGION}" \
    --stack-name "${STACK_NAME}" \
    --template-body "file://${TEMPLATE_FILE}" \
    --capabilities CAPABILITY_NAMED_IAM \
    --parameters "ParameterKey=KeyPairName,ParameterValue=${KEY_NAME}" 2>&1)"
  STATUS=$?
  set -e
  if [[ ${STATUS} -ne 0 ]]; then
    if grep -q "No updates are to be performed" <<<"${UPDATE_OUTPUT}"; then
      echo "No habia cambios pendientes en la pila."
    else
      echo "${UPDATE_OUTPUT}" >&2
      exit ${STATUS}
    fi
  else
    echo "Esperando UPDATE_COMPLETE..."
    aws cloudformation wait stack-update-complete \
      --region "${REGION}" \
      --stack-name "${STACK_NAME}"
  fi
else
  echo "Creando pila ${STACK_NAME}..."
  aws cloudformation create-stack \
    --region "${REGION}" \
    --stack-name "${STACK_NAME}" \
    --template-body "file://${TEMPLATE_FILE}" \
    --capabilities CAPABILITY_NAMED_IAM \
    --parameters "ParameterKey=KeyPairName,ParameterValue=${KEY_NAME}" >/dev/null

  echo "Esperando CREATE_COMPLETE..."
  aws cloudformation wait stack-create-complete \
    --region "${REGION}" \
    --stack-name "${STACK_NAME}"
fi

echo
echo "Outputs de la pila:"
aws cloudformation describe-stacks \
  --region "${REGION}" \
  --stack-name "${STACK_NAME}" \
  --query 'Stacks[0].Outputs[*].[OutputKey,OutputValue]' \
  --output table
