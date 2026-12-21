output "instance_public_ips" {
  description = "Public IP addresses of the EC2 web servers"
  value       = aws_instance.web[*].public_ip
}

output "alb_dns_name" {
  description = "DNS name of the Application Load Balancer"
  value       = aws_lb.techfest.dns_name
}