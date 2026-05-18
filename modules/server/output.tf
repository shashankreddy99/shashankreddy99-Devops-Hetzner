#output "server_id" {
# value = hcloud_server.new-server.id
#}

output "server_id" {
  value = hcloud_server.server.id
}
