output "user_pool_id" {
  value       = var.user_pool_id
  description = "string ||| The id for the user pool."
}

output "client_id" {
  value       = var.client_id
  description = "string ||| The id of the user pool client."
}

output "jwt_issuer" {
  value       = "https://cognito-idp.${split("_", var.user_pool_id)[0]}.amazonaws.com/${var.user_pool_id}"
  description = "string ||| The OIDC issuer (token endpoint) used to validate JWTs minted by this user pool. The region is derived from the user pool id."
}

output "jwt_audiences" {
  value       = [var.client_id]
  description = "list(string) ||| The allowed JWT audiences (the user pool client ids). A JWT authorizer validates the token's `aud` claim (or `client_id` for Cognito access tokens) against this list."
}

output "identity_pool_id" {
  value       = var.identity_pool_id
  description = "string ||| The id of the identity pool."
}

output "client_secret_secret_id" {
  value       = nonsensitive(var.client_secret != "") ? aws_secretsmanager_secret.client_secret[0].id : ""
  description = "string ||| The secret id for the AWS secrets manager secret that contains the client_secret for the cognito user pool. Will return an empty string if the parameter is not provided in the inputs."
}

output "access_key_id_secret_id" {
  value       = nonsensitive(var.access_key_id != "") ? aws_secretsmanager_secret.access_key_id[0].id : ""
  description = "string ||| The secret id for the AWS secrets manager secret that contains the access key id for the cognito user pool."
}

output "secret_access_key_secret_id" {
  value       = nonsensitive(var.secret_access_key != "") ? aws_secretsmanager_secret.secret_access_key[0].id : ""
  description = "string ||| The secret id for the AWS secrets manager secret for the secret access key for the cognito user pool."
}

output "access_role_arn" {
  value       = var.access_role_arn
  description = "string ||| The ARN of the IAM role that applications assume to access the user pool. Will return an empty string if the parameter is not provided in the inputs."
}
