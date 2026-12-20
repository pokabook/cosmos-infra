module "vpc" {
  source   = "./modules/vpc"
  for_each = local.regions

  region        = each.key
  vpc_name      = "${var.name}-${each.key}"
  vpc_cidr      = var.vpc_cidrs[each.key]
  instance_type = var.instance_type
}

module "node" {
  source   = "./modules/node"
  for_each = var.nodes

  region        = each.value
  name          = "${var.name}-${each.key}"
  vpc_id        = module.vpc[each.value].vpc_id
  subnet_id     = module.vpc[each.value].public_subnet_id
  instance_type = var.instance_type
  public_key    = file(pathexpand(var.ssh_public_key_path))
  ssh_cidrs     = [local.myip]
}
