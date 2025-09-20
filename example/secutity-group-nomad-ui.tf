resource "aws_security_group" "nomad_ui" {
  name        = "nomad-ui-secure"
  description = "Allow Nomad UI access only from trusted IPs"
  vpc_id      = var.vpc_id

  ingress {
    from_port   = 4646
    to_port     = 4646
    protocol    = "tcp"
    cidr_blocks = [var.trusted_ip]
  }

  ingress {
    from_port   = 4647
    to_port     = 4648
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.trusted_ip]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}