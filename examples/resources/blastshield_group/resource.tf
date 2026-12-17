resource "blastshield_group" "web_servers" {
  name = "web-servers"

  endpoints = [
    {
      id      = blastshield_endpoint.web_server.id
      expires = 0
    }
  ]

  users = []

  tags = {
    environment = "production"
  }
}

# Membership from rules (requires API 2.1.0): a member matches a rule when all its
# conditions match. The server generates the members (endpoints, users and agents are
# then read-only), and the groups of endpoints and nodes leave rule-based groups out.
resource "blastshield_group" "production_endpoints" {
  name = "production-endpoints"

  membership_rules = [
    {
      entity_type = "endpoints"
      conditions = [
        { kind = "tag", key = "environment", value = "production" },
        { kind = "gateway", gateway_id = blastshield_node.gateway.id },
      ]
    },
    {
      entity_type = "users"
      conditions = [
        { kind = "text", field = "idp_username", match = "ends_with", value = "@example.com" },
      ]
    },
  ]
}
