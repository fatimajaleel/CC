terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    http = {
      source  = "hashicorp/http"
      version = "~> 3.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

variable "aws_region" {
  description = "AWS region for the lab stack"
  type        = string
}

variable "availability_zone" {
  description = "Availability Zone for the public subnet and EC2 instances"
  type        = string
}

variable "ami_id" {
  description = "Amazon Linux 2023 x86-64 AMI ID in ap-southeast-1"
  type        = string
}

variable "vpc_cidr_block" {
  description = "CIDR block for the VPC"
  type        = string
  validation {
    condition     = can(cidrnetmask(var.vpc_cidr_block))
    error_message = "vpc_cidr_block must be a valid IPv4 CIDR block."
  }
}

variable "subnet_cidr_block" {
  description = "CIDR block for the public subnet inside the VPC"
  type        = string
  validation {
    condition     = can(cidrnetmask(var.subnet_cidr_block))
    error_message = "subnet_cidr_block must be a valid IPv4 CIDR block."
  }
}

variable "env_prefix" {
  description = "Unique environment prefix used for naming and tagging"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for proxy and backends"
  type        = string
}

variable "public_key" {
  description = "Path to the SSH public key file"
  type        = string
}

variable "backend_servers" {
  description = "List of Apache backend server definitions"
  type = list(object({
    name        = string
    suffix      = string
    script_path = string
  }))
  validation {
    condition     = length(distinct([for s in var.backend_servers : s.name])) == 3 && contains([for s in var.backend_servers : s.name], "web-1") && contains([for s in var.backend_servers : s.name], "web-2") && contains([for s in var.backend_servers : s.name], "web-3")
    error_message = "backend_servers must contain the distinct names web-1, web-2, and web-3."
  }
}
