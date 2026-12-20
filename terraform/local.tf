locals {
  myip    = "${chomp(data.http.myip.response_body)}/32"
  regions = toset(values(var.nodes))
}
