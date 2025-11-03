module "eks_stack" {
  source = "../../"

  region       = "us-east-1"
  cluster_name = "microservices-eks"
  environment  = "prod"

  # Use a strong secret (this can come from Vault, SSM, or CI/CD secret store)
  db_password  = "Prod$StrongSecretKey2025!"
}
