# DemocracyWatch wireframes (index, wireframes, app). Old: S3 website democracywatch-wireframes-944599182879 + CloudFront E3ERQKGOQGK9WH.
# AWS 472542740583 (profile startups), eu-north-1. Skill aws-infra. No custom domain: served on the
# CloudFront default hostname only (output site_url). Moved from 944599182879 on 2026-11-23.
#   terraform init && terraform apply && ./deploy.sh

terraform {
  required_version = ">= 1.10"
  required_providers {
    aws = { source = "hashicorp/aws", version = "~> 6.0" }
  }
  backend "s3" {
    bucket       = "tfstate-472542740583"
    key          = "democracywatch/prod.tfstate"
    region       = "eu-north-1"
    profile      = "startups"
    use_lockfile = true
    encrypt      = true
  }
}

locals {
  tags = { app = "democracywatch", env = "prod", owner = "jakub", managed-by = "terraform", repo = "ventures/democracywatch" }
}

provider "aws" {
  region  = "eu-north-1"
  profile = "startups"
  default_tags { tags = local.tags }
}
provider "aws" {
  alias   = "us_east_1"
  region  = "us-east-1"
  profile = "startups"
  default_tags { tags = local.tags }
}
# Required by the module; unused (no hosts, no legacy zone).
provider "aws" {
  alias   = "legacy"
  region  = "us-east-1"
  profile = "default"
}

resource "aws_resourcegroups_group" "app" {
  name        = "app-democracywatch"
  description = "All resources of democracywatch - tag app is democracywatch"
  resource_query {
    query = jsonencode({ ResourceTypeFilters = ["AWS::AllSupported"], TagFilters = [{ Key = "app", Values = ["democracywatch"] }] })
  }
}

module "site" {
  source     = "/Users/jakubbares/.claude/skills/aws-infra/templates/terraform/modules/static-site"
  providers  = { aws = aws, aws.us_east_1 = aws.us_east_1, aws.legacy = aws.legacy }
  name       = "democracywatch-prod"
  hosts      = []
  zone_id    = ""
  front_door = false

}

output "bucket" { value = module.site.bucket }
output "distribution_id" { value = module.site.distribution_id }
output "site_url" { value = "https://${module.site.distribution_domain}/" }
