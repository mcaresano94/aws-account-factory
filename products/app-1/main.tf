
#############################   PROD-ACCOUNT   ########################################

resource "aws_servicecatalog_provisioned_product" "prod" {

  name = var.project_name 

  product_id               = var.ct_product_id
  provisioning_artifact_id = var.ct_artifact_id

  provisioning_parameters { # This is the SSO user with admin privileges to the new account
    key   = "SSOUserEmail"
    value = var.sso_email
  }
  provisioning_parameters { # This is the ROOT email for the new account
    key   = "AccountEmail"
    value = "aws+${var.project_name}@yogananda-srf.org" # Replace with your project name
  }
  provisioning_parameters {
    key   = "AccountName"
    value = var.prod_account
  }
  provisioning_parameters {
    key   = "ManagedOrganizationalUnit"
    value = local.account_env_ous["prod"]
  }
  provisioning_parameters {
    key   = "SSOUserFirstName"
    value = var.sso_first_name
  }
  provisioning_parameters {
    key   = "SSOUserLastName"
    value = var.sso_last_name
  }
}

#############################   DEV-ACCOUNT   ########################################

resource "aws_servicecatalog_provisioned_product" "dev" {

  name = var.project_name 
  product_id               = data.aws_servicecatalog_product.account_factory.id
  provisioning_artifact_id = local.active_artifact[0].id

  provisioning_parameters { # This is the SSO user with admin privileges to the new account
    key   = "SSOUserEmail"
    value = var.sso_email
  }
  provisioning_parameters { # This is the ROOT email for the new account
    key   = "AccountEmail"
    value = "aws+${var.dev_account}@yogananda-srf.org" # Replace with your project name
  }
  provisioning_parameters {
    key   = "AccountName"
    value = var.dev_account
  }
  provisioning_parameters {
    key   = "ManagedOrganizationalUnit"
    value = local.account_env_ous["dev"]
  }
  provisioning_parameters {
    key   = "SSOUserFirstName"
    value = var.sso_first_name
  }
  provisioning_parameters {
    key   = "SSOUserLastName"
    value = var.sso_last_name
  }
}

#############################   TEST-ACCOUNT   ########################################

resource "aws_servicecatalog_provisioned_product" "test" {

  name = var.project_name 
  product_id               = data.aws_servicecatalog_product.account_factory.id
  provisioning_artifact_id = local.active_artifact[0].id

  provisioning_parameters { # This is the SSO user with admin privileges to the new account
    key   = "SSOUserEmail"
    value = var.sso_email
  }
  provisioning_parameters { # This is the ROOT email for the new account
    key   = "AccountEmail"
    value = "aws+${var.test_account}@yogananda-srf.org" # Replace with your project name
  }
  provisioning_parameters {
    key   = "AccountName"
    value = var.test_account
  }
  provisioning_parameters {
    key   = "ManagedOrganizationalUnit"
    value = local.account_env_ous["test"]
  }
  provisioning_parameters {
    key   = "SSOUserFirstName"
    value = var.sso_first_name
  }
  provisioning_parameters {
    key   = "SSOUserLastName"
    value = var.sso_last_name
  }
}

#############################   QA-ACCOUNT   ########################################

resource "aws_servicecatalog_provisioned_product" "qa" {

  name = var.project_name 
  product_id               = data.aws_servicecatalog_product.account_factory.id
  provisioning_artifact_id = local.active_artifact[0].id

  provisioning_parameters { # This is the SSO user with admin privileges to the new account
    key   = "SSOUserEmail"
    value = var.sso_email
  }
  provisioning_parameters { # This is the ROOT email for the new account
    key   = "AccountEmail"
    value = "aws+${var.qa_account}@yogananda-srf.org" # Replace with your project name
  }
  provisioning_parameters {
    key   = "AccountName"
    value = var.qa_account
  }
  provisioning_parameters {
    key   = "ManagedOrganizationalUnit"
    value = local.account_env_ous["qa"]
  }
  provisioning_parameters {
    key   = "SSOUserFirstName"
    value = var.sso_first_name
  }
  provisioning_parameters {
    key   = "SSOUserLastName"
    value = var.sso_last_name
  }
}