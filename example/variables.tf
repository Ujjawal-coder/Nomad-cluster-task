variable "aws_region" {
  description = "AWS region"
  default     = "us-east-1"
}

variable "vpc_id" {
  description = "VPC ID"
}

variable "vpc_cidr" {
  description = "CIDR of your VPC"
}

variable "subnet_ids" {
  description = "List of subnet IDs"
  type        = list(string)
}

variable "ami" {
  description = "AMI ID to use for Nomad nodes"
  default     = "ami-0c02fb55956c7d316" # Ubuntu 20.04 LTS in us-east-1, update as needed
}

variable "instance_type" {
  description = "Instance type"
  default     = "t3.medium"
}

variable "key_name" {
  description = "SSH key pair name"
}

variable "ssh_pub_key" {
  description = "Path to SSH public key"
  default     = "~/.ssh/id_rsa.pub"
}

variable "trusted_ip" {
  description = "Your trusted public IP for UI and SSH, e.g., '1.2.3.4/32'"
}

variable "cluster_name" {
  description = "Name prefix for resources"
  default     = "nomad-cluster"
}

variable "nomad_server_count" {
  description = "Number of Nomad servers"
  default     = 1
}

variable "nomad_client_count" {
  description = "Number of Nomad clients"
  default     = 1
}