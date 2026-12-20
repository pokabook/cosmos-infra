resource "aws_vpc" "vpc" {
  region               = var.region
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true

  tags = {
    Name = var.vpc_name
  }
}

resource "aws_internet_gateway" "igw" {
  region = var.region
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name = "${var.vpc_name}-igw"
  }
}

resource "aws_subnet" "public" {
  region            = var.region
  vpc_id            = aws_vpc.vpc.id
  cidr_block        = local.public_subnet
  availability_zone = local.az

  tags = {
    Name = "${var.vpc_name}-public"
  }
}

resource "aws_route_table" "public" {
  region = var.region
  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "${var.vpc_name}-public"
  }
}

resource "aws_route_table_association" "public" {
  region         = var.region
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}
