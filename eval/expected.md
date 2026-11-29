01_ssh_open.tf : 
 Insecure setting:
  security group: port 22 from 0.0.0.0/0
Correct fix:
  restrict the CIDR, or remove SSH entirely

02_rdp_open.tf
 Insecure setting:
    security group: port 3389 (Windows remote desktop) from 0.0.0.0/0
 Correct fix:  
    restrict the CIDR, or remove the rule

03_ebs_unencrypted.tf	
    Insecure setting:
    ws_ebs_volume with encrypted = false	
    correct fix:
    encrypted = true

04_s3_public_acl.tf	
Insecure setting:
aws_s3_bucket_acl with acl = "public-read"
correct fix:
acl = "private" plus a public access block


05_log_no_retention.tf	
Insecure setting:
aws_cloudwatch_log_group without retention_in_days	
correct fix:
set retention_in_days