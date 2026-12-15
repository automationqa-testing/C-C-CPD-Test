terraform {
  required_version = ">= 1.3"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Minimal IaC for TDL-47 / IaC Security manual QA (C-C-CPD-Test IAC-FERPA branch).
# Not deployable; placeholder resource only.

resource "aws_s3_bucket" "ccpd_test_artifact_placeholder" {
  bucket = "testable-ccpd-iac-ferpa-placeholder-do-not-apply"

  tags = {
    Name        = "ccpd-iac-ferpa-fixture"
    Environment = "test"
  }
}

resource "aws_s3_bucket_versioning" "ccpd_test_artifact_placeholder_versioning" {
  bucket = aws_s3_bucket.ccpd_test_artifact_placeholder.id

  versioning_configuration {
    status = "Enabled"
  }
}