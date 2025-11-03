resource "aws_secretsmanager_secret" "this" {
  name        = var.secret_name
  description = "Managed by Terraform for ${var.secret_name}"
  kms_key_id  = "alias/aws/secretsmanager"
}

resource "aws_secretsmanager_secret_version" "this" {
  secret_id     = aws_secretsmanager_secret.this.id
  secret_string = jsonencode({ password = var.secret_value })
}
