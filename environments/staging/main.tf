module "eks_stack" {
  source = "../../"

  region       = "us-east-1"
  cluster_name = "microservices-eks"
  environment  = "staging"

  # For demo purposes, use a fake password (use Secrets Manager in real world)
  db_password  = "StagingRandomPassw0rd!@#"
}
