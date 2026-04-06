terraform {
  required_providers {
    hcloud = {
      source  = "hetznercloud/hcloud"
      #version = "1.14.8"
      version = "~> 1.60"
    }
 } 
}

provider "hcloud" {
  token = var.hcloud_token
}


#resource "hcloud_ssh_key" "main" {
 # name       = "my-ssh-key"
  #public_key = file("c:/Users/HP-USER/Downloads/shashank.pub")
#}


