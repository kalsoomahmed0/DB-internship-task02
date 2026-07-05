variable "aws_region" {
  description = "AWS region to deploy resources in"
  type        = string
  default     = "us-east-1"
}

variable "db_identifier" {
  description = "Identifier for the primary RDS instance"
  type        = string
  default     = "internship-db"
}

variable "db_name" {
  description = "Name of the initial database schema"
  type        = string
  default     = "internship_management"
}

variable "db_engine" {
  description = "Database engine"
  type        = string
  default     = "mysql"
}

variable "db_engine_version" {
  description = "Database engine version"
  type        = string
  default     = "8.4"
}

variable "db_instance_class" {
  description = "Instance class for both primary and replica"
  type        = string
  default     = "db.t3.micro"
}

variable "db_allocated_storage" {
  description = "Allocated storage in GiB"
  type        = number
  default     = 20
}

variable "db_username" {
  description = "Master username for the database"
  type        = string
  default     = "admin"
}

variable "db_password" {
  description = "Master password for the database"
  type        = string
  sensitive   = true
}

variable "publicly_accessible" {
  description = "Whether the DB instances should be publicly accessible"
  type        = bool
  default     = true
}

variable "allowed_ip" {
  description = "IP address (CIDR) allowed to connect to the database"
  type        = string
}
