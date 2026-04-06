variable "name" { 
    type = string
     }
variable "size" { 
 type = number
 default = 50
  }
variable "server_id" { 
    type = string
     }
variable "automount" { 
    type = bool
    default = true
  }
variable "format" { 
    type = string 
    default = "ext4"
     }
