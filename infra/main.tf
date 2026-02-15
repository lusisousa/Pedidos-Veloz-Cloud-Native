provider "aws" {
  region = "us-east-1"
}

# Example EKS cluster skeleton
module "eks" {
  source          = "terraform-aws-modules/eks/aws"
  cluster_name    = "loja-veloz"
  cluster_version = "1.29"
}
