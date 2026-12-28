mock_provider "aws" {}

run "web_rules" {
  command = plan

  variables {
    vpc_id      = "vpc-0123456789abcdef0"
    client_cidr = "203.0.113.10/32"
  }

  assert {
    condition = (
      aws_security_group.web.vpc_id == var.vpc_id &&
      aws_vpc_security_group_ingress_rule.https.cidr_ipv4 == var.client_cidr &&
      aws_vpc_security_group_ingress_rule.https.ip_protocol == "tcp" &&
      aws_vpc_security_group_ingress_rule.https.from_port == 443 &&
      aws_vpc_security_group_ingress_rule.https.to_port == 443
    )
    error_message = "Expected scoped TCP 443 ingress."
  }
  assert {
    condition = (
      aws_vpc_security_group_egress_rule.https.cidr_ipv4 == "0.0.0.0/0" &&
      aws_vpc_security_group_egress_rule.https.ip_protocol == "tcp" &&
      aws_vpc_security_group_egress_rule.https.from_port == 443 &&
      aws_vpc_security_group_egress_rule.https.to_port == 443
    )
    error_message = "Expected TCP 443 egress."
  }
}
