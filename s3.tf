resource "aws_s3_bucket" "application_bucket" {
  bucket = "${var.project_name}-app-bucket-20261125"
  force_destroy = true
}

resource "aws_s3_bucket_versioning" "application" {
  bucket = aws_s3_bucket.application_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket" "glue_bucket" {
  bucket = "${var.project_name}-glue-bucket-20261125"
  force_destroy = true
}

resource "aws_s3_bucket_versioning" "glue" {
  bucket = aws_s3_bucket.glue_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}