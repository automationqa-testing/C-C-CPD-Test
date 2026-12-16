# TDL-87: aggregates scenario modules so a full-repo scan exercises every bucket.
# Individual scenarios can also be scanned under terraform/<scenario>/ (see scripts/run-checkov.sh).

provider "aws" {
  region = var.aws_region

  # Static analysis only — satisfies provider block without real credentials.
  skip_credentials_validation = true
  skip_requesting_account_id  = true
  skip_metadata_api_check     = true
  access_key                  = "AKIA_TDL87_STATIC_SCAN_ONLY"
  secret_key                  = "static-scan-only-not-for-apply"
}

module "firewall" {
  source = "./firewall"

  name_prefix = var.resource_name_prefix
}

module "unencrypted_storage" {
  source = "./unencrypted-storage"

  name_prefix = var.resource_name_prefix
}

module "public_storage" {
  source = "./public-storage"

  name_prefix = var.resource_name_prefix
}

module "cis_benchmark" {
  source = "./cis-benchmark"

  name_prefix = var.resource_name_prefix
}