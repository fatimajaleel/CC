variable "env_prefix" {
  description = "Environment prefix for naming and tagging"
  type        = string
}

variable "instance_name" {
  description = "Logical name of the EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string
}

variable "availability_zone" {
  description = "Availability Zone for the EC2 instance"
  type        = string
}

variable "subnet_id" {
  description = "Public subnet ID"
  type        = string
}

variable "security_group_id" {
  description = "Security group ID attached to the instance"
  type        = string
}

variable "public_key" {
  description = "Path to the SSH public key file"
  type        = string
}

variable "script_path" {
  description = "Path to the User Data setup script relative to project root"
  type        = string
}

variable "instance_suffix" {
  description = "Unique suffix used for key pair naming"
  type        = string
}

variable "common_tags" {
  description = "Common tags applied to all resources"
  type        = map(string)
}
