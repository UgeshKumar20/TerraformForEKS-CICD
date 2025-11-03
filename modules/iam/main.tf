module "app_irsa" {
  source  = "terraform-aws-modules/iam-role-for-service-accounts-eks/aws"
  version = "~> 3.0"

  name            = "app-s3-access"
  cluster_name    = var.cluster_name
  namespace       = "app"
  service_account = "app-service-account"

  policy_json = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = ["s3:GetObject"]
      Resource = "arn:aws:s3:::my-app-bucket/*"
    }]
  })
}
module "github_oidc_role" {
  source  = "terraform-aws-modules/iam-role/aws"
  version = "~> 6.0"

  name = "GitHubOIDC-Terraform"

  assume_role_policy = data.aws_iam_policy_document.github_oidc.json

  managed_policy_arns = [
    "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy",
    "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy",
    "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryFullAccess",
  ]
}

data "aws_iam_policy_document" "github_oidc" {
  statement {
    effect = "Allow"
    actions = ["sts:AssumeRoleWithWebIdentity"]
    principals {
      type        = "Federated"
      identifiers = ["arn:aws:iam::868998551456:oidc-provider/token.actions.githubusercontent.com"]
    }
    condition {
      test     = "StringLike"
      variable = "token.actions.githubusercontent.com:sub"
      values   = ["repo:Ugeshsparkzzz20/FrontEnd.git:ref:refs/heads/main"]
    }
  }
}
