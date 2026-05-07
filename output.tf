output "load_balancer_dns" {
  description = "ALB DNS Name"
  value       = aws_lb.external_elb.dns_name
}

output "webserver1_public_ip" {
  value = aws_instance.webserver1.public_ip
}

output "webserver2_public_ip" {
  value = aws_instance.webserver2.public_ip
}

output "rds_endpoint" {
  value = aws_db_instance.default.endpoint
}