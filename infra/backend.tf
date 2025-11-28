# infra/backend.tf

terraform {
  backend "http" {
    # The address will be set by '-backend-config' in the CI job
    # But the username and auth methods are static.

    username       = "gitlab-ci-token"
    lock_method    = "POST"
    unlock_method  = "DELETE"
    retry_wait_min = 5
  }
}