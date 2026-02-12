data "aws_vpc" "this"{
    id = var.vpc_id
}

data "aws_instance" "ec2"{
    instance_id = var.instance_id
}

data "aws_route53_resolver_endpoint" "outbound"{
    resolver_endpoint_id = var.resolver_endpoint_id
}

resource "aws_vpc_dns_support" "enable" {
  vpc_id = var.vpc_id
}

resource "aws_vpc_dns_hostnames" "enable" {
  vpc_id = var.vpc_id
}

resource "aws_security_group_rule" "allow_dns_udp" {
  type = "egress"
  from_port = 53
  to_port = 53
  protocol = "udp"
  security_group_id = data.aws_instance.ec2.vpc_security_group_ids[0]

  cidr_blocks=[
    for ip in data.data.aws_route53_resolver_endpoint.outbound.ip_address:
        "${ip.ip}/32"
  ]
}

resource "aws_security_group_rule" "allow_dns_tcp" {
    type = "egress"
    from_port = 53
    to_port = 53
    protocol = "tcp"
    security_group_id = data.aws_instance.ec2.vpc_security_group_ids[0]

    cidr_blocks=[
        for ip in data.data.aws_route53_resolver_endpoint.outbound.ip_address:
            "${ip.ip}/32"
    ]
  
}