# Firewall
module "my_firewall" {
  source = "./modules/firewall"
  #firewall_ids = [hcloud_firewall.this.id]
  firewall_ids = [module.my_firewall.firewall_id]
  
  name   = "my-firewall"
  rules = [
    {
      direction  = "in"
      protocol   = "icmp"
      source_ips = ["0.0.0.0/0", "::/0"]
    },
    {
      direction  = "in"
      protocol   = "tcp"
      port       = "80-85"
      source_ips = ["0.0.0.0/0", "::/0"]
    }
  ]
}


# Server
module "server" {
  source       = "./modules/server"
  name         = var.name
  image        = var.image
  server_type  = var.server_type
  location     = var.location
  ssh_keys     = ["shashank-runner-key"] 
  firewall_ids = [module.my_firewall.firewall_id]
  #firewall_ids = [module.my_firewall.this_id]
  user_data_file = "templates/user_data.yaml"
}

# Volume
module "server_volume" {
  source    = "./modules/volumes"
  name      = "volume1"
  size      = 50
  server_id = module.server.server_id
}
