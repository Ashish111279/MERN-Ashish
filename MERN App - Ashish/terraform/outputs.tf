output "web_public_ip" {
  description = "Public IP address of the web EC2 instance"
  value       = aws_instance.web.public_ip
}

output "web_private_ip" {
  description = "Private IP address of the web EC2 instance"
  value       = aws_instance.web.private_ip
}

output "db_private_ip" {
  description = "Private IP address of the database EC2 instance"
  value       = aws_instance.db.private_ip
}

output "vpc_id" {
  description = "Created VPC ID"
  value       = aws_vpc.main.id
}
