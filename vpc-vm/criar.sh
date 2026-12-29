#!/usr/bin/env bash
# Equivalente em gcloud ao passo a passo feito pelo Console.
set -euo pipefail

ZONE=us-central1-a
REGION=us-central1

gcloud services enable compute.googleapis.com

gcloud compute networks create vpc-lab --subnet-mode=custom
gcloud compute networks subnets create subnet-lab \
  --network=vpc-lab --region="$REGION" --range=10.10.0.0/24

gcloud compute firewall-rules create vpc-lab-allow-ssh-iap \
  --network=vpc-lab --allow=tcp:22 --source-ranges=35.235.240.0/20
gcloud compute firewall-rules create vpc-lab-allow-http \
  --network=vpc-lab --allow=tcp:80 --source-ranges=0.0.0.0/0 --target-tags=http-server

gcloud compute instances create vm-lab \
  --zone="$ZONE" --machine-type=e2-micro --subnet=subnet-lab --tags=http-server \
  --image-family=debian-12 --image-project=debian-cloud \
  --metadata=startup-script='#!/bin/bash
apt-get update && apt-get install -y nginx'
