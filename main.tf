provider "aws"{
    region = var.region
}

module "ec2_dns" {
    source = "./modules/ec2_dns"

    instance_id = var.instance_id
    resolver_endpoint_id = var.resolver_endpoint_id
    vpc_id = var.vpc_id
  
}