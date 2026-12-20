data "aws_ec2_instance_type_offerings" "azs" {
  region        = var.region
  location_type = "availability-zone"

  filter {
    name   = "instance-type"
    values = [var.instance_type]
  }
}
