terraform {
  required_version = ">= 1.13.0, < 2.0.0"
}

module "context" {
  source = "git::https://github.com/OpenProjectX/terraform-modules.git//modules/context?ref=ac4ae82b01a092037d37edd3bdd472edc419a26c"
  context = {
    application    = "payments"
    component      = "api"
    owner          = "payments"
    cost_center    = "engineering"
    classification = "internal"
    environment    = "prod"
  }
}
output "tags" { value = module.context.tags }
output "name" { value = module.context.name }
