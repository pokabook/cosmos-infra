locals {
  az            = sort(data.aws_ec2_instance_type_offerings.azs.locations)[0]
  public_subnet = cidrsubnet(var.vpc_cidr, 8, 1)
}
