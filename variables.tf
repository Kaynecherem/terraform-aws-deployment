variable "project_name" {
  description = "Project name prefix for resources"
  type        = string
  default     = "cloud-inventory"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "eu-north-1"
}

variable "key_pair_name" {
  description = "Name of the existing SSH key pair in AWS"
  type        = string
}

variable "public_key_path" {
  description = "Path to the public key to upload as key pair if needed"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}

variable "ec2_instance_type" {
  description = "EC2 instance type for the app"
  type        = string
  default     = "t3.nano"
}

variable "app_port" {
  description = "Port your Spring Boot app listens on"
  type        = number
  default     = 8080
}

# RDS variables for MySQL
variable "db_username" {
  description = "MySQL master username"
  type        = string
}

variable "db_password" {
  description = "MySQL master password"
  type        = string
  sensitive   = true
}

variable "db_name" {
  description = "Initial database name"
  type        = string
  default     = "inventorydb"
}

variable "db_instance_class" {
  description = "RDS instance class"
  type        = string
  default     = "db.t3.micro"
}

variable "db_allocated_storage" {
  description = "Allocated storage for RDS in GB"
  type        = number
  default     = 20
}

variable "db_engine_version" {
  description = "MySQL engine version for RDS"
  type        = string
  default     = "8.0.35"
}

# S3 path to your app JAR
variable "app_jar_s3_key" {
  description = "S3 key object path for the Spring Boot JAR in the storage bucket"
  type        = string
  default     = "app/app.jar"
}
