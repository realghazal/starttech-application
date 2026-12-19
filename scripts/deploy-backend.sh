#!/usr/bin/env bash
set -euo pipefail
: "${AWS_REGION:?Set AWS_REGION}"
: "${ECR_REPOSITORY_URI:?Set ECR_REPOSITORY_URI}"
: "${EKS_CLUSTER_NAME:?Set EKS_CLUSTER_NAME}"
SHA="${GITHUB_SHA:-$(git rev-parse HEAD)}"
aws eks update-kubeconfig --region "${AWS_REGION}" --name "${EKS_CLUSTER_NAME}"
kubectl apply -f k8s/
kubectl -n default set image deployment/starttech-backend backend-api="${ECR_REPOSITORY_URI}:${SHA}"
kubectl -n default rollout status deployment/starttech-backend --timeout=5m
