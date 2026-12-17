# List all destination NAT policies
data "blastshield_destination_nat_policies" "all" {}

# Filter destination NAT policies by name
data "blastshield_destination_nat_policies" "office" {
  name = ["office-services"]
}
