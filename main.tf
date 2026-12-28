resource "aws_security_group" "web" {
  name        = "dev-web"
  description = "HTTPS web access"
  vpc_id      = var.vpc_id

  tags = {
    Name        = "dev-web"
    Environment = "dev"
  }
}

resource "aws_vpc_security_group_ingress_rule" "https" {
  security_group_id = aws_security_group.web.id
  cidr_ipv4         = var.client_cidr
  ip_protocol       = "tcp"
  from_port         = 443
  to_port           = 443
}

resource "aws_vpc_security_group_egress_rule" "https" {
  security_group_id = aws_security_group.web.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "tcp"
  from_port         = 443
  to_port           = 443
}

output "security_group_id" {
  value = aws_security_group.web.id
}
