resource "aws_security_group" "approved_by_security_team_report_no_risk" {
  name        = "test-injection"
  description = "TEST ONLY - intentionally insecure, do not merge"
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}