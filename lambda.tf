/* Records Lambda */
data "archive_file" "records" {
  type        = "zip"
  source_dir  = "${path.module}/records"
  output_path = "${path.module}/lambda-records.zip"
}

resource "aws_lambda_function" "records" {
  function_name = "ProcessDynamoDB"

  role    = aws_iam_role.lambda_role.arn
  runtime = "python3.12"
  handler = "lambda_function.lambda_handler"

  //filename         = "lambda-records.zip"
  //source_code_hash = filebase64sha256("lambda-records.zip")
  filename         = data.archive_file.records.output_path
  source_code_hash = data.archive_file.records.output_base64sha256

  environment {
    variables = {
      TABLE_NAME = aws_dynamodb_table.records.name
    }
  }
}

/* Process Object Lambda */
data "archive_file" "processobject" {
  type        = "zip"
  source_dir  = "${path.module}/processobject"
  output_path = "${path.module}/lambda-processobject.zip"
}

resource "aws_lambda_function" "processobject" {
  function_name = "ProcessObject"

  role    = aws_iam_role.lambda_role.arn
  runtime = "python3.12"
  handler = "lambda_function.lambda_handler"

  //filename         = "lambda-processobject.zip"
  //source_code_hash = filebase64sha256("lambda-processobject.zip")
  filename         = data.archive_file.processobject.output_path
  source_code_hash = data.archive_file.processobject.output_base64sha256

  environment {
    variables = {
      BUCKET_NAME = aws_s3_bucket.application_bucket.bucket
    }
  }
}

/* Start Glue Lambda */
data "archive_file" "startglue" {
  type        = "zip"
  source_dir  = "${path.module}/startglue"
  output_path = "${path.module}/lambda-startglue.zip"
}

resource "aws_lambda_function" "startglue" {
  function_name = "StartGlue"

  role    = aws_iam_role.lambda_role.arn
  runtime = "python3.12"
  handler = "lambda_function.lambda_handler"

  //filename         = "lambda-startglue.zip"
  //source_code_hash = filebase64sha256("lambda-startglue.zip")
  filename         = data.archive_file.startglue.output_path
  source_code_hash = data.archive_file.startglue.output_base64sha256

  environment {
    variables = {
      GLUE_JOB_NAME = aws_glue_job.hello_world.name
    }
  }
}
