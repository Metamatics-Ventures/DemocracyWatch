#!/usr/bin/env bash
# Uploads ./site to the bucket and invalidates CloudFront. Reads names from Terraform outputs.
set -euo pipefail
cd "$(dirname "$0")"
export AWS_PROFILE=startups
SRC="${SITE_DIR:-site}"
BUCKET=$(terraform output -raw bucket)
DIST=$(terraform output -raw distribution_id)
aws s3 sync "$SRC" "s3://$BUCKET/" --exclude ".DS_Store" --delete
aws cloudfront create-invalidation --distribution-id "$DIST" --paths "/*" --query Invalidation.Id --output text
echo "Live: $(terraform output -raw site_url)"
