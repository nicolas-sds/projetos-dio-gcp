#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

REGION=us-central1
ZONE=us-central1-a

gcloud services enable compute.googleapis.com

# Rede e firewall (health check e proxy do Load Balancer)
gcloud compute networks create vpc-web --subnet-mode=custom
gcloud compute networks subnets create subnet-web \
  --network=vpc-web --region="$REGION" --range=10.20.0.0/24
gcloud compute firewall-rules create vpc-web-allow-lb \
  --network=vpc-web --allow=tcp:80 \
  --source-ranges=130.211.0.0/22,35.191.0.0/16 --target-tags=web

# Instance Template
gcloud compute instance-templates create template-web \
  --machine-type=e2-micro --region="$REGION" --subnet=subnet-web --tags=web \
  --image-family=debian-12 --image-project=debian-cloud \
  --metadata-from-file=startup-script=startup.sh

# Managed Instance Group com autoscaling
gcloud compute health-checks create http hc-web --port=80
gcloud compute instance-groups managed create mig-web \
  --zone="$ZONE" --template=template-web --size=2 \
  --health-check=hc-web --initial-delay=180
gcloud compute instance-groups managed set-named-ports mig-web \
  --zone="$ZONE" --named-ports=http:80
gcloud compute instance-groups managed set-autoscaling mig-web \
  --zone="$ZONE" --min-num-replicas=2 --max-num-replicas=3 \
  --target-cpu-utilization=0.6

# Load Balancer HTTP externo global
gcloud compute backend-services create backend-web --global \
  --load-balancing-scheme=EXTERNAL_MANAGED --protocol=HTTP \
  --port-name=http --health-checks=hc-web
gcloud compute backend-services add-backend backend-web --global \
  --instance-group=mig-web --instance-group-zone="$ZONE"
gcloud compute url-maps create lb-web --default-service=backend-web
gcloud compute target-http-proxies create proxy-web --url-map=lb-web
gcloud compute addresses create ip-lb-web --global
gcloud compute forwarding-rules create fr-web --global \
  --load-balancing-scheme=EXTERNAL_MANAGED \
  --address=ip-lb-web --target-http-proxy=proxy-web --ports=80

echo "IP do Load Balancer (leva alguns minutos para responder):"
gcloud compute addresses describe ip-lb-web --global --format='value(address)'
