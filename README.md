# Terraform remote backend module for aws
Terraform module which initialize remote tf-backend back-storage using DynamoDB and S3

## Examples
- [Complete Example](https://github.com/tf-mod/terraform-aws-tfbackend/tree/master/examples/complete)
- [Simple Example](https://github.com/tf-mod/terraform-aws-tfbackend/tree/master/examples/simple)

## DynamoDB billing mode
Since v1.1.0 the lock table defaults to `PAY_PER_REQUEST` (on-demand). A lock table gets only a few requests per `plan`/`apply`, so on-demand costs close to $0, while the old default (PROVISIONED, 5 RCU / 5 WCU) cost about $3/month per table.

Set `dynamodb_billing_mode = "PROVISIONED"` to keep the old behavior. `dynamodb_read_capacity` and `dynamodb_write_capacity` apply only in that mode.
