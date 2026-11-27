terraform {
  required_version = ">= 1.4.0"
}

module "orders_logs" {
  source         = "./modules/log-policy-v1.2.0"
  policy_name    = "orders-stage"
  retention_days = 7
}
