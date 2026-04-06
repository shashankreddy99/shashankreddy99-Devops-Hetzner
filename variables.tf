variable "hcloud_token" {
  description = "Hetzner Cloud API token"
  type        = string
  sensitive   = true
}

variable "name" {
  default = "new-server"
}

variable "image" {
  default = "ubuntu-24.04"
}

variable "server_type" {
  default = "cx23"
}

variable "location" {
  default = "hel1"
}

variable "ssh_keys" {
  type    = list(string)
  default = ["k.shashankreddy1998@gmail.com"]
}

variable "user_data_file" {
  default = "templates/user_data.yaml"
}

#variable "user_data_file" {
 # description = "Path to the user_data template file"
  #type        = string
#}

#variable "firewall_ids" {
 # type = list(number)
#}


output "firewall_id" {
  value = hcloud_firewall.this.id
}
