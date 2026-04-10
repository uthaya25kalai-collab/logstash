terraform {
    required_providers {
      aws = {
        source = "hashicorp/aws"
        version = "~>6.22"
      }
    }
}

#default AWS provider is set to the Mumbai region
provider "aws" {
  region = "ap-south-1"
}

provider "aws" {
  alias = "singapore"
  region = "ap-southeast-1"
}

provider "aws" {
  alias = "malaysia"
  region = "ap-southeast-5"
}