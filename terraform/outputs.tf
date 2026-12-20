output "nodes" {
  value = {
    for key, node in module.node : key => {
      region     = var.nodes[key]
      public_ip  = node.public_ip
      private_ip = node.private_ip
    }
  }
}
