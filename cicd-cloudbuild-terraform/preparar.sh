#!/usr/bin/env bash
# Executar uma vez no Cloud Shell, antes de criar o gatilho.
set -euo pipefail

PROJECT_ID="${PROJECT_ID:-$(gcloud config get-value project)}"
SA="cloudbuild-terraform@${PROJECT_ID}.iam.gserviceaccount.com"

gcloud services enable cloudbuild.googleapis.com compute.googleapis.com \
  iam.googleapis.com --project="$PROJECT_ID"

# Bucket do estado do Terraform, com versionamento
gcloud storage buckets create "gs://${PROJECT_ID}-tfstate" \
  --project="$PROJECT_ID" --location=us-central1 --uniform-bucket-level-access
gcloud storage buckets update "gs://${PROJECT_ID}-tfstate" --versioning

# Conta de serviço usada pelo gatilho
gcloud iam service-accounts create cloudbuild-terraform \
  --project="$PROJECT_ID" --display-name="Cloud Build - Terraform"

for ROLE in roles/compute.instanceAdmin.v1 roles/compute.networkAdmin roles/logging.logWriter; do
  gcloud projects add-iam-policy-binding "$PROJECT_ID" \
    --member="serviceAccount:${SA}" --role="$ROLE" --condition=None >/dev/null
done

gcloud storage buckets add-iam-policy-binding "gs://${PROJECT_ID}-tfstate" \
  --member="serviceAccount:${SA}" --role=roles/storage.objectAdmin >/dev/null

echo "Pronto. Use a conta de serviço ${SA} no gatilho."
