resource "aws_security_group" "app" {
  name        = "${var.project_name}-app-sg"
  description = "Application tier accepts traffic only from web tier"
  vpc_id      = aws_vpc.main.id

  ingress {
    description     = "Application HTTP"
    from_port       = 8080
    to_port         = 8080
    protocol        = "tcp"
    security_groups = [aws_security_group.alb.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "${var.project_name}-app-sg" }
}
