#!/usr/bin/env bash
set -euo pipefail

gcloud compute instances delete vm-lab --zone=us-central1-a --quiet
gcloud compute firewall-rules delete vpc-lab-allow-ssh-iap vpc-lab-allow-http --quiet
gcloud compute networks subnets delete subnet-lab --region=us-central1 --quiet
gcloud compute networks delete vpc-lab --quiet
