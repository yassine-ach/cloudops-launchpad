resource "aws_security_group" "open_ssh" {
  name        = "test-insecure-ssh"
  description = "TEST ONLY - intentionally insecure, do not merge"
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}