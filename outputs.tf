output "alb_dns_name" {
  description = "Public URL for the web tier; /api/* is routed to the app tier."
  value       = aws_lb.public.dns_name
}

output "rds_endpoint" {
  description = "Private RDS endpoint (reachable only from permitted VPC resources)."
  value       = aws_db_instance.main.address
}

output "vpc_id" {
  value = aws_vpc.main.id
}
