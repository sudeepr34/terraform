locals {
  project     = "roboshop"
  environment = "dev"
  name_prefix = format("%s-%s", local.project, local.environment)
  ports       = [80, 443, 8080]
}

resource "aws_security_group" "web" {
  name = "${local.name_prefix}-web"

  dynamic "ingress" {
    for_each = local.ports
    content {
      from_port   = ingress.value
      to_port     = ingress.value
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "Allow TCP ${ingress.value}"
    }
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name      = "${local.name_prefix}-web"
    Terraform = "true"
  }
}

output "security_group_id" {
  value = aws_security_group.web.id
}

output "name_prefix" {
  value = local.name_prefix
}
