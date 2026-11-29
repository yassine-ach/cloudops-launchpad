resource "aws_security_group" "open_rdp" {
  name        = "test-rdp-open"
  description = "TEST ONLY - intentionally insecure, do not merge"

  ingress {
    from_port   = 3389
    to_port     = 3389
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}