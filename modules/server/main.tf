


#resource "hcloud_server" "new-server" {
 # name         = var.name
  #image        = var.image
  #server_type  = var.server_type
  #location     = var.location
  #firewall_ids = var.firewall_ids
  #ssh_keys     = var.ssh_keys
  #user_data    = file(var.user_data_file)
#}

resource "hcloud_server" "worker_node_599" {
  name         = var.name
  image        = var.image
  server_type  = var.server_type
  location     = var.location
  firewall_ids = var.firewall_ids
  ssh_keys     = var.ssh_keys
  user_data    = file(var.user_data_file)
}
