#!/usr/bin/env bash
set -euo pipefail

PROJECT_ID="${PROJECT_ID:-$(gcloud config get-value project)}"
REGION=us-central1

gcloud services enable container.googleapis.com --project="$PROJECT_ID"

gcloud container clusters create-auto online-boutique \
  --project="$PROJECT_ID" --region="$REGION"
gcloud container clusters get-credentials online-boutique \
  --project="$PROJECT_ID" --region="$REGION"

[ -d "$HOME/microservices-demo" ] || git clone --depth 1 --branch v0 \
  https://github.com/GoogleCloudPlatform/microservices-demo.git "$HOME/microservices-demo"
kubectl apply -f "$HOME/microservices-demo/release/kubernetes-manifests.yaml"

kubectl wait --for=condition=available --timeout=900s deployment --all
kubectl get pods
kubectl get service frontend-external
