#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

PROJECT_ID="${PROJECT_ID:-$(gcloud config get-value project)}"
REGION=us-central1
IMAGE="${REGION}-docker.pkg.dev/${PROJECT_ID}/dio-lab/app-cloud-run:v1"

gcloud services enable run.googleapis.com cloudbuild.googleapis.com \
  artifactregistry.googleapis.com --project="$PROJECT_ID"

gcloud artifacts repositories create dio-lab \
  --project="$PROJECT_ID" --repository-format=docker --location="$REGION"

# Compilação da imagem
gcloud builds submit --project="$PROJECT_ID" --tag="$IMAGE" .

# Deploy com CPU e memória definidas
gcloud run deploy app-cloud-run \
  --project="$PROJECT_ID" --region="$REGION" --image="$IMAGE" \
  --cpu=1 --memory=512Mi --min-instances=0 --max-instances=2 \
  --allow-unauthenticated
