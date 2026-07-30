variable "aws_region" {
  description = "AWS region for the GhostBusters Terraform PR Review demo."
  type        = string
  default     = "ap-south-1"
}

variable "ami_id" {
  description = "AMI ID for the demo EC2 instance. Use a non-production AMI only if planning is required; do not apply this demo."
  type        = string
}
