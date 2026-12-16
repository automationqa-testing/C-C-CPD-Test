variable "aws_region" {
  description = "AWS region for static Terraform (Checkov/KICS scan only; no apply)."
  type        = string
  default     = "us-east-1"
}

variable "resource_name_prefix" {
  description = "Prefix for resource names in this validation repo."
  type        = string
  default     = "tdl87-checkov-validation"
}