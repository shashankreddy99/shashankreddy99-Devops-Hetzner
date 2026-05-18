variable "name" { type = string }

variable "rules" {
  type = list(object({
    direction  = string
    protocol   = string
    port       = optional(string)
    source_ips = list(string)
  }))
}


#variable "firewall_ids" {
 # type        = list(number)
  #description = "List of firewall IDs to attach to the server"
#}

