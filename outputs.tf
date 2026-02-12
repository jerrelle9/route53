output "resolver_ips"{
    description = "IPs of the Route 53 outbound resolver"
    value = module.ec2_dns.resolver_ips
}

output "instance_id"{
    value = var.instance_id
}

output "vpc_id" {
  value =var.vpc_id
}