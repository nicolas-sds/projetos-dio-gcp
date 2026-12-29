#!/usr/bin/env bash
set -euo pipefail

gcloud container clusters delete online-boutique --region=us-central1 --quiet
