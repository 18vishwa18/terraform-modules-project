resource "aws_s3_bucket" "instance" {
  bucket        = var.bucket_name
  force_destroy = true
}
