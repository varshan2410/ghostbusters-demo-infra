# GhostBusters Terraform PR Review Demo

This repository is a small, safe Terraform demo for GhostBusters Terraform PR Review workflows.

No infrastructure should be applied from this repository. Do not run `terraform apply`, `terraform destroy`, or any command that mutates AWS resources from this demo.

## Demo PR Change

The optional demo pull request changes the EC2 instance size in `main.tf`:

```diff
-  instance_type = "t3.large"
+  instance_type = "t3.medium"
```

That PR is only needed when demonstrating GhostBusters PR Reviews. The baseline repository itself should remain a non-applied review fixture.

## Local Review Only

You may inspect or format the Terraform files locally, but avoid any AWS mutation. If you need to demonstrate review behavior, create a branch and make only the instance type change shown above.
