# Scenario 1 — Open firewall / open ingress (TDL-87 bucket: open_firewall → iac.open_firewall_score)

resource "aws_security_group" "tdl87_open_ssh_from_internet" {
  name        = "${var.name_prefix}-open-ssh"
  description = "TDL-87: intentionally allows SSH from 0.0.0.0/0"

  ingress {
    description = "SSH from anywhere"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_security_group_rule" "tdl87_wide_open_ingress" {
  type              = "ingress"
  security_group_id = aws_security_group.tdl87_open_ssh_from_internet.id
  from_port         = 3389
  to_port           = 3389
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"]
  description       = "RDP from anywhere (additional open port)"
}