terraform {
  backend "s3" {
    bucket       = "terraform-automation-state-2026-4827"
    key          = "terraform-automation/dev/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}