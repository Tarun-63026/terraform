terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.73.0"
    }
  }
}

#Provide authentication
provider "aws" {
  region = "us-east-1"
}
