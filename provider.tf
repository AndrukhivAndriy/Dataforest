terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "=6.20.0"
    }
    hcp = {
      source  = "hashicorp/hcp"
      version = "~> 0.100.0"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5.3"
    }
  }

  required_version = ">= 1.5.0"

  backend "s3" {
    bucket = "terraformprodnicely"
    key    = "state/terraform.tfstate"
    region = "eu-central-1"
    # dynamodb_table = "terraform-state-lock"
    encrypt = true
  }
}

provider "aws" {
  profile = "default"
  region  = var.region
}

provider "hcp" {}
