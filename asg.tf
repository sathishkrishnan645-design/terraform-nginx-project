# -------------------------
# Auto Scaling Group
# -------------------------
resource "aws_autoscaling_group" "nginx_asg" {
  name                = "nginx-asg"
  desired_capacity    = 3
  max_size            = 3
  min_size            = 3
  vpc_zone_identifier = data.aws_subnets.default.ids # ✅ same subnets as ALB
  health_check_type   = "EC2"

  launch_template {
    id      = aws_launch_template.nginx_lt.id
    version = "$Latest"
  }

  target_group_arns = [aws_lb_target_group.nginx_tg.arn]
}

