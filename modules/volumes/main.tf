#resource "hcloud_volume" "master" {
 # name      = "volume1"
  #size      = 50
  #server_id = hcloud_server.new_server.id
  #automount = true
  #format    = "ext4"
#}


resource "hcloud_volume" "master" {
  name      = var.name
  size      = var.size
  server_id = var.server_id
  automount = var.automount
  format    = var.format
}
