# Scenario 4 — CIS-tagged Checkov findings (→ iac.cis_benchmark_score when CIS metadata is present)
#
# Uses insecure configs commonly mapped to CIS AWS Foundations checks in Checkov.
# After scan, confirm check_id + benchmarks[] in expected-results/checkov-report-*.json.

resource "aws_cloudtrail" "tdl87_cis_trail" {
  name                          = "${var.name_prefix}-cis-trail"
  s3_bucket_name                = "${var.name_prefix}-cis-trail-logs"
  include_global_service_events = true
  enable_log_file_validation    = false
  is_multi_region_trail         = false
}

resource "aws_s3_bucket" "tdl87_cis_trail_logs" {
  bucket        = "${var.name_prefix}-cis-trail-logs"
  force_destroy = true
}

resource "aws_iam_account_password_policy" "tdl87_cis_weak" {
  minimum_password_length        = 6
  require_lowercase_characters     = false
  require_numbers                  = false
  require_uppercase_characters     = false
  require_symbols                  = false
  allow_users_to_change_password   = true
  max_password_age                 = 0
  password_reuse_prevention        = 0
}