resource "aws_security_group" "qa" {
  ingress {
    from_port   = 22
    to_port     = 22
    protocol     = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_ebs_volume" "qa" {
  availability_zone = "us-east-2a"
  size              = 10
  encrypted         = false
}

resource "aws_s3_bucket" "qa" {
  bucket = "qa-tdl87-bucket"
  acl    = "public-read"
}