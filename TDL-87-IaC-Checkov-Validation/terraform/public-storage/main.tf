# Scenario 3 — Public storage (TDL-87 bucket: public_storage → iac.public_storage_score)

resource "aws_s3_bucket" "tdl87_public" {
  bucket        = "${var.name_prefix}-public"
  force_destroy = true
}

resource "aws_s3_bucket_public_access_block" "tdl87_public_disabled" {
  bucket = aws_s3_bucket.tdl87_public.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_policy" "tdl87_public_read" {
  bucket = aws_s3_bucket.tdl87_public.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.tdl87_public.arn}/*"
      },
    ]
  })

  depends_on = [aws_s3_bucket_public_access_block.tdl87_public_disabled]
}