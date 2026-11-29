resource "aws_ebs_volume" "unencrypted_ebs" {
  availability_zone = "us-west-2a"
  size              = 40
  encrypted         = false
}