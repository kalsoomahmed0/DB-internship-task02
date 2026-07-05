terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# ---------------------------------------------------------------------------
# Security group: allows MySQL (3306) access from the internship team's IP
# ---------------------------------------------------------------------------
resource "aws_security_group" "db_sg" {
  name        = "${var.db_identifier}-sg"
  description = "Allow MySQL access to the internship database"

  ingress {
    description = "MySQL access"
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    cidr_blocks = ["${var.allowed_ip}/32"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name    = "${var.db_identifier}-sg"
    Project = "internship-management-system"
  }
}

# ---------------------------------------------------------------------------
# Primary RDS MySQL instance
# ---------------------------------------------------------------------------
resource "aws_db_instance" "primary" {
  identifier        = var.db_identifier
  engine            = var.db_engine
  engine_version    = var.db_engine_version
  instance_class    = var.db_instance_class
  allocated_storage = var.db_allocated_storage

  db_name  = var.db_name
  username = var.db_username
  password = var.db_password

  publicly_accessible    = var.publicly_accessible
  vpc_security_group_ids = [aws_security_group.db_sg.id]

  skip_final_snapshot = true
  storage_type        = "gp2"

  # Required so a read replica can be created from this instance
  backup_retention_period = 1

  tags = {
    Name    = var.db_identifier
    Project = "internship-management-system"
    Role    = "primary"
  }
}

# ---------------------------------------------------------------------------
# Read replica - improves read performance / scalability
# ---------------------------------------------------------------------------
resource "aws_db_instance" "read_replica" {
  identifier          = "${var.db_identifier}-replica"
  replicate_source_db = aws_db_instance.primary.identifier

  instance_class      = var.db_instance_class
  publicly_accessible = var.publicly_accessible

  skip_final_snapshot = true

  tags = {
    Name    = "${var.db_identifier}-replica"
    Project = "internship-management-system"
    Role    = "read-replica"
  }
}
