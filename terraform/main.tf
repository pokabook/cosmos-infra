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

  region            = each.value
  name              = "${var.name}-${each.key}"
  vpc_id            = module.vpc[each.value].vpc_id
  subnet_id         = module.vpc[each.value].public_subnet_id
  instance_type     = var.instance_type
  volume_iops       = var.volume_iops
  volume_throughput = var.volume_throughput
  public_key        = file(pathexpand(var.ssh_public_key_path))
  ssh_cidrs         = [local.myip]
  http_cidrs        = each.key == "val-1" ? [local.myip] : []
}

module "p2p" {
  source   = "./modules/p2p"
  for_each = var.nodes

  region            = each.value
  security_group_id = module.node[each.key].security_group_id
  port              = 26656
  peers             = { for k, n in module.node : k => "${n.public_ip}/32" if k != each.key }
}

module "metrics" {
  source   = "./modules/p2p"
  for_each = { for k, r in var.nodes : k => r if k != "val-1" }

  region            = each.value
  security_group_id = module.node[each.key].security_group_id
  port              = 26660
  peers             = { val-1 = "${module.node["val-1"].public_ip}/32" }
}
