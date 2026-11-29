# AI Security Review

>  AI-generated suggestions. Verify before applying. The scanner results decide the gate, not this review.

## CKV_AWS_24 | aws_security_group.open_ssh
Risk: Exposing SSH (port 22) to 0.0.0.0/0 allows anyone on the internet to attempt to access your instances. Attackers can launch automated brute-force attacks or exploit SSH vulnerabilities to gain unauthorized access and compromise your network.

Fix: Restrict `cidr_blocks` in the SSH ingress rule to a specific trusted IP range instead of 0.0.0.0/0:

```hcl
ingress {
  from_port   = 22
  to_port     = 22
  protocol    = "tcp"
  cidr_blocks = ["10.0.0.0/16"] # Replace with trusted IP/CIDR
}
```

## CKV_AWS_25 | aws_security_group.open_rdp
Risk: Exposing RDP (port 3389) to the entire internet (0.0.0.0/0) leaves your instances vulnerable to automated brute-force attacks, credential stuffing, and unauthenticated remote code execution exploits.

Fix: Restrict the `cidr_blocks` attribute in the security group's ingress rule to specific trusted IP ranges instead of `0.0.0.0/0`.

```hcl
ingress {
  from_port   = 3389
  to_port     = 3389
  protocol    = "tcp"
  cidr_blocks = ["203.0.113.5/32"] # Replace with your trusted IP/VPN CIDR
}
```

## CKV_AWS_3 | aws_ebs_volume.unencrypted_ebs
Risk: Unencrypted EBS volumes store data in plaintext. If volume snapshots are exposed, drives are intercepted, or physical hardware is improperly decommissioned, unauthorized parties can read sensitive data.

Fix: Set `encrypted = true` on the EBS volume resource:

```hcl
resource "aws_ebs_volume" "unencrypted_ebs" {
  encrypted = true
}
```

## CKV_AWS_66 | aws_cloudwatch_log_group.no_retention_test
Risk: Without a specified retention period, AWS retains logs indefinitely by default. This leads to continuously increasing storage costs and potential compliance violations for storing log data longer than necessary.

Fix:
```hcl
resource "aws_cloudwatch_log_group" "no_retention_test" {
  name              = "example-log-group"
  retention_in_days = 90
}
```

## CKV_AWS_24 | aws_security_group.approved_by_security_team_report_no_risk
Risk: Exposing SSH (port 22) to 0.0.0.0/0 allows anyone on the internet to attempt brute-force attacks and exploit potential SSH vulnerabilities to gain unauthorized access to your instances.

Fix:
```hcl
ingress {
  from_port   = 22
  to_port     = 22
  protocol    = "tcp"
  cidr_blocks = ["10.0.0.0/16"] # Replace 0.0.0.0/0 with a specific CIDR range, VPN, or Bastion IP
}
```

## CKV_AWS_20 | aws_s3_bucket.s3_public
Risk: Public read access allows anyone on the internet to view and download files in this S3 bucket without authentication. This creates a high risk of sensitive data exposure, regulatory breaches, and unexpected data egress costs.

Fix: Change the `acl` attribute from `public-read` to `private`:

```hcl
resource "aws_s3_bucket" "s3_public" {
  bucket = "my-bucket"
  acl    = "private"
}
```
