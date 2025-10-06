output "asg_name" {
  description = "Name of the Auto Scaling Group"
  value       = aws_autoscaling_group.nginx_asg.name
}

output "s3_bucket" {
  description = "S3 bucket name for website files"
  value       = aws_s3_bucket.website.bucket
}

output "alb_dns_name" {
  description = "Public DNS name of the ALB"
  value       = aws_lb.nginx_alb.dns_name
}

output "alb_target_group_arn" {
  description = "Target Group ARN for the ALB"
  value       = aws_lb_target_group.nginx_tg.arn
}

