provider "aws" {
  region = "us-east-1"
}

resource "aws_security_group" "secure" {
  name = "secure-security-group"

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
