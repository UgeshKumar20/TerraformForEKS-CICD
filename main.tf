# VPC Module
module "vpc" {
  source = "./modules/vpc"

  cluster_name = var.cluster_name
  environment  = var.environment
}

# EKS Module
module "eks" {
  source = "./modules/eks"

  cluster_name = var.cluster_name
  environment  = var.environment
  vpc_id       = module.vpc.vpc_id
  subnet_ids   = module.vpc.private_subnets
}

# IAM Module (IRSA)
module "iam" {
  source       = "./modules/iam"
  cluster_name = module.eks.cluster_name
}

# Secrets Manager Module
module "secrets_manager" {
  source       = "./modules/secrets_manager"
  secret_name  = "rds-${var.environment}-db-password"
  secret_value = var.db_password
}
