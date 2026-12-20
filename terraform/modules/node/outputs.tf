output "public_ip" {
  value = aws_instance.node.public_ip
}

output "security_group_id" {
  value = aws_security_group.node_sg.id
}

output "private_ip" {
  value = aws_instance.node.private_ip
}
