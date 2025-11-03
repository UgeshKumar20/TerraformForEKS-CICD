terraform {
  backend "s3" {
    bucket         = "mycompany-terraform-state"
    key            = "eks/staging/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-lock"
    encrypt        = true
  }
}
