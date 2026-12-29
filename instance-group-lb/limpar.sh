#!/usr/bin/env bash
set -euo pipefail

gcloud compute forwarding-rules delete fr-web --global --quiet
gcloud compute addresses delete ip-lb-web --global --quiet
gcloud compute target-http-proxies delete proxy-web --quiet
gcloud compute url-maps delete lb-web --quiet
gcloud compute backend-services delete backend-web --global --quiet
gcloud compute instance-groups managed delete mig-web --zone=us-central1-a --quiet
gcloud compute health-checks delete hc-web --quiet
gcloud compute instance-templates delete template-web --quiet
gcloud compute firewall-rules delete vpc-web-allow-lb --quiet
gcloud compute networks subnets delete subnet-web --region=us-central1 --quiet
gcloud compute networks delete vpc-web --quiet
