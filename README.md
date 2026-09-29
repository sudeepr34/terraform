# terraform

Hands-on Terraform examples for AWS, organised as a learning path. Each folder is an independent root module — `cd` into it and run Terraform there.

## Learning path

| Folder | Topic |
| --- | --- |
| `ec2/` | First EC2 + security group |
| `variables/` | Input variables instead of hardcoding |
| `conditions/` | Conditionals (`count`, ternary) |
| `loops/` | `count` with lists + Route53 |
| `for-loop/` | `for_each` maps |
| `data-source/` | Looking up AMIs with `data` sources |
| `function/` | `format`, `dynamic` blocks |
| `remote-state/` | S3 backend with state locking |

## Usage

```bash
cd ec2
terraform init
terraform plan
terraform apply
```

AWS credentials must be available (`AWS_PROFILE` or environment variables). Region defaults to `us-east-1`.

## Notes

- Security groups named `allow_all` intentionally open all ports for lab convenience. Do **not** reuse that pattern in production — restrict by port and CIDR.
- `remote-state/` expects an S3 bucket (`sudeep-remote-state` by default). Change the backend block before applying.
- Route53 examples use personal hosted-zone IDs; replace `zone_id` / `domain_name` variables with yours.
- `.terraform.lock.hcl` is committed so provider versions stay reproducible.

## License

MIT — see [LICENSE](LICENSE).
