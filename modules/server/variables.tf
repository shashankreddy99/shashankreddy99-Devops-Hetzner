variable "name" {
 # default = "new-server"
  default = "worker_node_599"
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

#variable "user_data_file" {
 # default = "templates/user_data.yaml"
#}

variable "user_data_file" {
  description = "Path to user_data template"
  type        = string
}

#variable "firewall_ids" {
 # type = list(string)
#}


variable "firewall_ids" {
  description = "List of firewall IDs to attach to the server"
  type        = list(string)
}
