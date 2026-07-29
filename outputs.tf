output "demo_instance_id" {
  description = "ID of the GhostBusters demo EC2 instance."
  value       = aws_instance.demo_nonprod.id
}

output "demo_instance_type" {
  description = "Instance type of the GhostBusters demo EC2 instance."
  value       = aws_instance.demo_nonprod.instance_type
}
