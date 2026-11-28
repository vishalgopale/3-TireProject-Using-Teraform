variable "aws_region" {
  description = "AWS region for deployment"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  type    = string
  default = "ha-3tier"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  type    = list(string)
  default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "web_subnet_cidrs" {
  type    = list(string)
  default = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "app_subnet_cidrs" {
  type    = list(string)
  default = ["10.0.21.0/24", "10.0.22.0/24"]
}

variable "db_subnet_cidrs" {
  type    = list(string)
  default = ["10.0.31.0/24", "10.0.32.0/24"]
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "web_min_size" {
  type    = number
  default = 2
}

variable "web_desired_capacity" {
  type    = number
  default = 2
}

variable "web_max_size" {
  type    = number
  default = 4
}

variable "app_min_size" {
  type    = number
  default = 2
}

variable "app_desired_capacity" {
  type    = number
  default = 2
}

variable "app_max_size" {
  type    = number
  default = 4
}

variable "db_name" {
  type    = string
  default = "appdb"
}

variable "db_username" {
  type      = string
  sensitive = true
  default   = "appadmin"
}

variable "db_password" {
  description = "Set this in terraform.tfvars or TF_VAR_db_password; use a strong password."
  type        = string
  sensitive   = true
}

variable "db_instance_class" {
  type    = string
  default = "db.t3.micro"
}

variable "db_allocated_storage" {
  type    = number
  default = 20
}

variable "db_engine_version" {
  description = "MySQL engine version supported by the selected AWS region"
  type        = string
  default     = "8.0"
}

variable "allowed_ssh_cidr" {
  description = "Optional trusted IPv4 CIDR for SSH; keep empty to disable SSH ingress."
  type        = string
  default     = ""
}
