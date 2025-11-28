#############################   DATA SOURCES   ########################################

data "aws_servicecatalog_product" "account_factory" {
  id = "product-id" # Replace with actual Product ID
}

data "aws_servicecatalog_provisioning_artifacts" "account_factory_artifacts" {
  product_id = data.aws_servicecatalog_product.account_factory.id
}

data "aws_organizations_organizational_unit" "prod_ou" {
  name      = "prod-ou" # Use the *exact* name of the OU
  parent_id = "parent-ou-id"
}

data "aws_organizations_organizational_unit" "dev_ou" {
  name      = "dev-ou" # Use the *exact* name of the OU
  parent_id = "parent-ou-id"
}

data "aws_organizations_organizational_unit" "staging_ou" {
  name      = "stg-ou" # Use the *exact* name of the OU
  parent_id = "parent-ou-id"
}

data "aws_organizations_organizational_unit" "qa_ou" {
  name      = "qa-ou" # Use the *exact* name of the OU
  parent_id = "parent-ou-id"
}

#############################   LOCALS   ########################################

locals {
  # This loops through all artifact versions and finds the one that is "active"
  active_artifact = [
    for artifact in data.aws_servicecatalog_provisioning_artifacts.account_factory_artifacts.provisioning_artifact_details :
    artifact if artifact.active == true
  ]
}

locals {
  # Map environment keys to the corresponding OU name (data source values)
  account_env_ous = {

    prod = "${data.aws_organizations_organizational_unit.prod_ou.name} (${data.aws_organizations_organizational_unit.prod_ou.id})"
    stg   = "${data.aws_organizations_organizational_unit.staging_ou.name} (${data.aws_organizations_organizational_unit.staging_ou.id})"
    qa   = "${data.aws_organizations_organizational_unit.qa_ou.name} (${data.aws_organizations_organizational_unit.qa_ou.id})"
    dev   = "${data.aws_organizations_organizational_unit.dev_ou.name} (${data.aws_organizations_organizational_unit.dev_ou.id})"

  }
}
#############################   MODULE CALL   ########################################

module "account_factory" {     # In this case, 4 accounts will be created.
  source = "./products/app-1"
  
  # Pass the required IDs as explicit input variables
  # These reference the local variables defined in the infra/data.tf file
    ct_product_id = data.aws_servicecatalog_product.account_factory.id
    ct_artifact_id = local.active_artifact[0].id
    sso_email = "matias.caresano@dinocloudconsulting.com"
    sso_first_name = "Matias"
    sso_last_name = "Caresano"
    project_name = "app-1"
    prod_account = "prod+${project_name}"
    dev_account = "dev+${project_name}"
    test_account = "test+${project_name}"
    qa_account = "qa+${project_name}"
}

module "account_factory" {     # In this case, 4 accounts will be created.
  source = "./products/app-2"
  
  # Pass the required IDs as explicit input variables
  # These reference the local variables defined in the infra/data.tf file
    ct_product_id = data.aws_servicecatalog_product.account_factory.id
    ct_artifact_id = local.active_artifact[0].id
    sso_email = "matias.caresano@dinocloudconsulting.com"
    sso_first_name = "Matias"
    sso_last_name = "Caresano"
    project_name = "app-2"
    prod_account = "prod+${project_name}"
    dev_account = "dev+${project_name}"
    test_account = "test+${project_name}"
    qa_account = "qa+${project_name}"
}
