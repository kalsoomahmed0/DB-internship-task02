output "primary_db_endpoint" {
  description = "Connection endpoint for the primary database"
  value       = aws_db_instance.primary.endpoint
}

output "primary_db_address" {
  description = "Hostname of the primary database"
  value       = aws_db_instance.primary.address
}

output "read_replica_endpoint" {
  description = "Connection endpoint for the read replica"
  value       = aws_db_instance.read_replica.endpoint
}

output "security_group_id" {
  description = "ID of the security group protecting the database"
  value       = aws_security_group.db_sg.id
}
