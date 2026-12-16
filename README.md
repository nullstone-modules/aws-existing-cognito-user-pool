# Existing Cognito User Pool

This module is used to store connection information for an existing Cognito user pool.

Provide the existing user pool id as well as the existing connection id.
Then use a capability (such as nullstone/aws-cognito-token-auth) to inject these ids into your application.

## User pool in another AWS account

Create an IAM role in the user pool's account and set `access_role_arn` to its ARN. This module does not create the role.

The role's trust policy must allow the account that runs your applications:

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": { "AWS": "arn:aws:iam::<application-account-id>:root" },
      "Action": "sts:AssumeRole"
    }
  ]
}
```

The role's permissions must include the Cognito actions your applications call on the user pool.

`access_key_id` and `secret_access_key` are still supported. To migrate without downtime:

1. Set `access_role_arn` and leave the access keys in place.
2. Update each application to assume the role.
3. Clear the access keys.
