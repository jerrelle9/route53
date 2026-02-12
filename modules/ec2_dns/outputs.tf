output "resolver_ips" {
  value = [
    for ip in data.data.aws_route53_resolver_endpoint.outbound.ip_address:
        ip.ip
  ]
}