#!/usr/bin/env bash
# Executar no Cloud Shell, um bloco por vez, para tirar os prints.
set -euo pipefail

PROJECT_ID="${PROJECT_ID:-$(gcloud config get-value project)}"
BUCKET="gs://${PROJECT_ID}-cloudshell-lab"

# 1. Contexto do ambiente
gcloud auth list
gcloud config set project "$PROJECT_ID"
gcloud config list

# 2. Git no Cloud Shell
git --version
[ -d "$HOME/projetos-dio-gcp" ] || git clone https://github.com/nicolas-sds/projetos-dio-gcp.git "$HOME/projetos-dio-gcp"
git -C "$HOME/projetos-dio-gcp" log --oneline -5

# 3. Operações básicas com gcloud storage
gcloud storage buckets create "$BUCKET" --location=us-central1 --uniform-bucket-level-access
echo "Arquivo criado pelo Cloud Shell em $(date)" > teste.txt
gcloud storage cp teste.txt "$BUCKET/"
gcloud storage ls -l "$BUCKET"

# 4. Limpeza
gcloud storage rm --recursive "$BUCKET"
rm teste.txt
