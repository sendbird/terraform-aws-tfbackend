variable "aws_account_id" {
  description = "The aws account id for the tf backend creation (e.g. 857026751867)"
}

variable "bucket_name" {
  description = "The s3 bucket name for terraform state. it can be same on account-level (e.g. 'my-terraform-state')"
}

variable "dynamodb_table" {
  description = "DynamoDB table name to store lock object for terraform operation"
}

variable "dynamodb_billing_mode" {
  description = "Billing mode of the DynamoDB lock table: PAY_PER_REQUEST (on-demand) or PROVISIONED. A lock table is almost idle, so on-demand costs close to $0."
  type        = string
  default     = "PAY_PER_REQUEST"

  validation {
    condition     = contains(["PAY_PER_REQUEST", "PROVISIONED"], var.dynamodb_billing_mode)
    error_message = "dynamodb_billing_mode must be PAY_PER_REQUEST or PROVISIONED."
  }
}

variable "dynamodb_read_capacity" {
  description = "The read_capacity value for the DynamoDB table to store lock object. Used only when dynamodb_billing_mode is PROVISIONED"
  default     = 5
}

variable "dynamodb_write_capacity" {
  description = "The write_capacity value for the DynamoDB table to store lock object. Used only when dynamodb_billing_mode is PROVISIONED"
  default     = 5
}

variable "tags" {
  description = "A map of tags"
  default     = {}
}
