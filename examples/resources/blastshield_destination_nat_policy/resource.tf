resource "blastshield_destination_nat_policy" "office" {
  name     = "office-services"
  enabled  = true
  gateways = [blastshield_node.gateway.id]

  # A rule's target is a gateway in NAT or source NAT mode, or an agent for a
  # single address (a /32 prefix)
  rules = [
    {
      prefix         = "10.200.0.0/24"
      target_node_id = blastshield_node.office_gateway.id
    }
  ]

  tags = {
    environment = "production"
  }
}
