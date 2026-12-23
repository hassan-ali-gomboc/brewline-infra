# Bucket for web server access logs
resource "aws_s3_bucket" "logs" {
  bucket = "brewline-demo-logs"
}

resource "aws_s3_bucket_acl" "logs" {
  bucket = aws_s3_bucket.logs.id
  acl    = "public-read"
}
