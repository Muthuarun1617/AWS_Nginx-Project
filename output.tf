output "alb_dns_name" {
  description = "The DNS name of the ALB"
  value = aws_lb.alb.dns_name
}

output "jump_host_public_ip" {
  description = "The Public IP Address of the Jump Host"
  value = aws_instance.jump_host.public_ip
}

output "ubuntu_private_ip" {
  description = "The Private IP Address of the Ubuntu Server"
  value = aws_instance.ubuntu_server.private_ip
}

output "target_group_arn" {
  description = "The ARN of the Target Group"
  value = aws_lb_target_group.target_group.arn
}

output "target_group_health_check" {
  description = "Target Group Health Check Path"
  value = aws_lb_target_group.target_group.health_check[0].path
}

output "target_group_health_check_interval" {
  description = "Health Check Interval for Target Group"
  value = aws_lb_target_group.target_group.health_check[0].interval
}
