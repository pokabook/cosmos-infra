resource "aws_vpc_security_group_ingress_rule" "p2p" {
  for_each = var.peers

  region            = var.region
  security_group_id = var.security_group_id
  ip_protocol       = "tcp"
  from_port         = var.port
  to_port           = var.port
  cidr_ipv4         = each.value
}
