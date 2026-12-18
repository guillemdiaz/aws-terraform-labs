terraform {
  required_version = ">= 1.15.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.23"
    }
  }

  backend "s3" {
    bucket       = "tf-state-751880655318-eu-north-1-an"
    key          = "platform/terraform.tfstate"
    region       = "eu-north-1"
    use_lockfile = true
  }
}