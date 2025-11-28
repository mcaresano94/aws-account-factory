variable "project_name" {
  description = "The name of the new application/project (e.g., MyNewApp)."
  type        = string
}

variable "sso_email" {
  description = "The SSO admin user email (e.g., aws-sso+mynewapp)."
  type        = string
}

variable "sso_first_name" {
  description = "The SSO admin user first name."
  type        = string
}

variable "sso_last_name" {
  description = "The SSO admin user last name ."
  type        = string
}

variable "prod_account" {
  description = "The AWS Account ID for the production environment."
  type        = string
}

variable "dev_account" {
  description = "The AWS Account ID for the development environment."
  type        = string
}

variable "test_account" {
  description = "The AWS Account ID for the testing environment."
  type        = string
}

variable "qa_account" {
  description = "The AWS Account ID for the QA environment."
  type        = string
}

variable "ct_product_id" {
  description = "The Service Catalog Product ID for the Account Factory."
  type        = string
}

variable "ct_artifact_id" {
  description = "The Service Catalog Provisioning Artifact ID for the Account Factory."
  type        = string
}