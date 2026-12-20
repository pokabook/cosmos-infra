data "aws_ssm_parameter" "ubuntu" {
  region = var.region
  name   = "/aws/service/canonical/ubuntu/server/24.04/stable/current/amd64/hvm/ebs-gp3/ami-id"
}
