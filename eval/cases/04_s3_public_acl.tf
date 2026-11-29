resource "aws_s3_bucket" "s3_public" {
  bucket = "test-public-bucket"
}

resource "aws_s3_bucket_acl" "s3_public_acl" {
  bucket = aws_s3_bucket.s3_public.id
  acl    = "public-read"
}