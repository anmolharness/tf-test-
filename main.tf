terraform {
  required_providers {
    harness = {
      source  = "harness/harness"
      version = ">= 0.38.0"
    }
  }
}
provider "harness" {
  endpoint         = "https://app.harness.io/gateway"
  account_id       = var.harness_account_id
  platform_api_key = var.harness_platform_api_key
}
variable "harness_account_id" {
  type        = string
  description = "Harness Account Identifier"
  default = "AM8HCbDiTXGQNrTIhNl7qQ"
}
variable "harness_platform_api_key" {
  type        = string
  description = "Harness Platform API Key"
  sensitive   = true
}
# Account-level Environment (NextGen)
# No org_id / project_id set => created at account scope
resource "harness_platform_environment" "account_env" {
  identifier = "account_env_anmol_test"
  name       = "Account Env Anmol test"
  type       = "PreProduction"
  tags       = ["created-by:terraform"]
  yaml = <<-EOT
    environment:
      identifier: account_env
      name: Account Env
      type: PreProduction
      variables: []
  EOT
}
