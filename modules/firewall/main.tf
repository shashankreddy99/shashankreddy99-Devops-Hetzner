resource "hcloud_firewall" "this" {
  name = var.name

  dynamic "rule" {
    for_each = var.rules
    content {
      direction  = rule.value.direction
      protocol   = rule.value.protocol
      port       = lookup(rule.value, "port", null)
      source_ips = rule.value.source_ips
    }
  }
}
