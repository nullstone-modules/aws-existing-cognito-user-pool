variable "user_pool_id" {
  type        = string
  description = "The id of the existing user pool. e.g. us-east-1_abcdef123"
}

variable "client_id" {
  type        = string
  description = "The id of the existing user pool client. e.g. abcdefabcdef1234567890123"
}

variable "client_secret" {
  type        = string
  default     = ""
  sensitive   = true
  description = "The client secret of the existing user pool app client."
}

variable "identity_pool_id" {
  type        = string
  description = "The id of the existing identity pool. e.g. us-east-1:abcd01234-ab01-cd23-ef45-abcd012345678"
}

variable "access_key_id" {
  type        = string
  default     = ""
  sensitive   = true
  description = <<EOF
The AWS Access Key Id for accessing this user pool.
Provide a value for this variable if the user pool is in another AWS account.
Leave this blank if the user pool is in this same AWS account.
EOF
}

variable "secret_access_key" {
  type        = string
  default     = ""
  sensitive   = true
  description = <<EOF
The AWS Secret Access Key for accessing this user pool.
Provide a value for this variable if the user pool is in another AWS account.
Leave this blank if the user pool is in this same AWS account.
EOF
}

variable "access_role_arn" {
  type        = string
  default     = ""
  nullable    = false
  description = <<EOF
The ARN of an existing IAM role that applications assume to access this user pool.
Provide a value for this variable if the user pool is in another AWS account. The role must be in that account.
Use this instead of access keys. Both can be set while applications migrate to the role.
Leave this blank if the user pool is in this same AWS account.
EOF

  validation {
    condition     = var.access_role_arn == "" || can(regex("^arn:[^:]+:iam::[0-9]{12}:role/.+$", var.access_role_arn))
    error_message = "access_role_arn must be blank or an IAM role ARN, e.g. arn:aws:iam::123456789012:role/cognito-access."
  }
}
