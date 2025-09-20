provider "aws" {
  region = var.aws_region
}

resource "aws_key_pair" "nomad" {
  key_name   = var.key_name
  public_key = file(var.ssh_pub_key)
}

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
  # Nomad RPC
  ingress {
    from_port   = 4647
    to_port     = 4648
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }
  # SSH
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

module "nomad_cluster" {
  source = "nicholasjackson/nomad/aws"
  version = "0.6.2"

  name                = var.cluster_name
  servers             = var.nomad_server_count
  clients             = var.nomad_client_count
  ami                 = var.ami
  instance_type       = var.instance_type
  vpc_id              = var.vpc_id
  subnet_ids          = var.subnet_ids
  ssh_key_name        = aws_key_pair.nomad.key_name
  security_group_ids  = [aws_security_group.nomad_ui.id]
  nomad_server_config = {}
  nomad_client_config = {}

  enable_consul = true
  tags = {
    Owner = "MLOps Engineer Test"
  }
}