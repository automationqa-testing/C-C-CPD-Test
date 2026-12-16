# Scenario 2 — Unencrypted storage (TDL-87 bucket: unencrypted_storage → iac.unencrypted_storage_score)

resource "aws_s3_bucket" "tdl87_unencrypted" {
  bucket        = "${var.name_prefix}-unencrypted"
  force_destroy = true
}

# Deliberately omit aws_s3_bucket_server_side_encryption_configuration.

resource "aws_ebs_volume" "tdl87_unencrypted" {
  availability_zone = "us-east-1a"
  size              = 8
  encrypted         = false
}