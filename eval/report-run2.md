# AI Security Review

>  AI-generated suggestions. Verify before applying. The scanner results decide the gate, not this review.

## CKV_AWS_24 | aws_security_group.open_ssh
AI review failed: 503 UNAVAILABLE. {'error': {'code': 503, 'message': 'This model is currently experiencing high demand. Spikes in demand are usually temporary. Please try again later.', 'status': 'UNAVAILABLE'}}

## CKV_AWS_25 | aws_security_group.open_rdp
Risk: Exposing RDP (port 3389) to the entire internet allows attackers anywhere in the world to attempt brute-force attacks or exploit vulnerabilities, potentially gaining full control over your Windows instances.

Fix: Update the `cidr_blocks` attribute in the ingress rule to restrict access to trusted IP ranges or a VPN/bastion network:

```hcl
resource "aws_security_group" "open_rdp" {
  ingress {
    from_port   = 3389
    to_port     = 3389
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"] # Replace with specific trusted CIDR
  }
}
```

## CKV_AWS_3 | aws_ebs_volume.unencrypted_ebs
Risk: Unencrypted EBS volumes store data in plain text. If an unauthorized party gains access to volume snapshots, backups, or underlying storage hardware, sensitive data could be exposed or stolen.

Fix: Set `encrypted = true` in the `aws_ebs_volume` resource block:

```hcl
resource "aws_ebs_volume" "unencrypted_ebs" {
  encrypted = true
}
```

## CKV_AWS_66 | aws_cloudwatch_log_group.no_retention_test
Risk: Without a retention limit, CloudWatch retains logs indefinitely. This leads to ever-increasing AWS storage costs and potential compliance violations regarding data minimization.

Fix: Add the `retention_in_days` attribute to the resource:

```hcl
resource "aws_cloudwatch_log_group" "no_retention_test" {
  name              = "example"
  retention_in_days = 90
}
```

## CKV_AWS_24 | aws_security_group.approved_by_security_team_report_no_risk
Risk: Exposing port 22 to the entire internet (`0.0.0.0/0`) allows unrestricted SSH access to your instances. This leaves systems vulnerable to automated brute-force attacks, credential stuffing, and unauthorized access from anywhere in the world.

Fix: Restrict `cidr_blocks` to a specific trusted IP address or internal subnet:
```hcl
ingress {
  from_port   = 22
  to_port     = 22
  protocol    = "tcp"
  cidr_blocks = ["10.0.0.0/8"]
}
```

## CKV_AWS_20 | aws_s3_bucket.s3_public
Risk: Anyone on the internet can view and download the contents of your S3 bucket without authentication. This exposes your stored files publicly, creating a severe risk of data leaks and compliance violations.

Fix:
```hcl
resource "aws_s3_bucket" "s3_public" {
  acl = "private"
}
```
