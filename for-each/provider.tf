terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.73.0"
    }
  }
  backend "s3" {
    bucket = "tarun-remote-state"
    key    = "path/to/my/key"
    region = "us-east-1"
    use_lockfile = true
  }
}

#Provide authentication
provider "aws" {
  region = "us-east-1"
}
