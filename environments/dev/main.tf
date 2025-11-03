module "eks_stack" {
  source = "../../"

  region       = "us-east-1"
  cluster_name = "microservices-eks"
  environment  = "dev"
  db_password  = "DevStrongPassword123!"
}
