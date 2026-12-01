/* Upload the script to S3 with Terraform */
resource "aws_s3_object" "glue_script" {
  bucket = aws_s3_bucket.glue_bucket.id

  key    = "scripts/hello_world.py"
  source = "${path.module}/glue-scripts/hello_world.py"

  etag         = filemd5("${path.module}/glue-scripts/hello_world.py")
  content_type = "text/x-python"
}

resource "aws_glue_job" "hello_world" {
  name     = "HelloWorld"
  role_arn = aws_iam_role.glue_role.arn

  command {
    name = "glueetl"

    /*script_location = "s3://${aws_s3_bucket.glue_bucket.bucket}/scripts/hello_world.py" */
    script_location = "s3://${aws_s3_bucket.glue_bucket.bucket}/${aws_s3_object.glue_script.key}"
    python_version  = "3"
  }

  glue_version = "4.0"
  max_retries  = 0

  depends_on = [
    aws_s3_object.glue_script
  ]
}

