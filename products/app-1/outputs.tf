# infra/outputs.tf

###########################   LOCALS   ########################################
locals {
dev_account_outputs = { 
    for output in aws_servicecatalog_provisioned_product.prod.outputs : 
    output.key => output.value
  }
prod_account_outputs = { 
  for output in aws_servicecatalog_provisioned_product.dev.outputs : 
  output.key => output.value
}
test_account_outputs = { 
  for output in aws_servicecatalog_provisioned_product.test.outputs : 
  output.key => output.value
}
qa_account_outputs = { 
  for output in aws_servicecatalog_provisioned_product.qa.outputs : 
  output.key => output.value
}
}

# When a new product is added, four new locals are needed.
###########################   OUTPUTS   ########################################

output "dev_id" {
  description = "Account ID for Dev environment"
  value       = local.dev_account_outputs["AccountId"] 
}

output "prod_id" {
  description = "Account ID for Prod environment"
  value       = local.prod_account_outputs["AccountId"]
}

output "test_id" {
  description = "Account ID for Test environment"
  value       = local.test_account_outputs["AccountId"]
}

output "qa_id" {
  description = "Account ID for QA environment"
  value       = local.qa_account_outputs["AccountId"]
}

# When a new product is added, four new outputs are needed.