terraform {
  required_version = ">= 1.3.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Uncomment for remote state (recommended for teams)
  backend "s3" {
     bucket         = "amzn-pri-swp-13-2"
     key            = "infra/terraform.tfstate"
     region         = "us-east-1"
     //dynamodb_table = "terraform-lock"
     //encrypt        = true
   }
}
