/* REST API */
resource "aws_api_gateway_rest_api" "api" {
  name = "RegionalRESTAPI"
}

/* Resource 1 */
resource "aws_api_gateway_resource" "records" {
  rest_api_id = aws_api_gateway_rest_api.api.id
  parent_id   = aws_api_gateway_rest_api.api.root_resource_id
  path_part   = "records"
}

/* Resource 2 */
resource "aws_api_gateway_resource" "processobject" {
  rest_api_id = aws_api_gateway_rest_api.api.id
  parent_id   = aws_api_gateway_rest_api.api.root_resource_id
  path_part   = "processobject"
}

/* Resource 3 */
resource "aws_api_gateway_resource" "startglue" {
  rest_api_id = aws_api_gateway_rest_api.api.id
  parent_id   = aws_api_gateway_rest_api.api.root_resource_id
  path_part   = "startglue"
}

/* ANY Methods */
resource "aws_api_gateway_method" "records" {
  rest_api_id   = aws_api_gateway_rest_api.api.id
  resource_id   = aws_api_gateway_resource.records.id
  http_method   = "ANY"
  authorization = "NONE"
}

resource "aws_api_gateway_method" "processobject" {
  rest_api_id   = aws_api_gateway_rest_api.api.id
  resource_id   = aws_api_gateway_resource.processobject.id
  http_method   = "ANY"
  authorization = "NONE"
}

resource "aws_api_gateway_method" "startglue" {
  rest_api_id   = aws_api_gateway_rest_api.api.id
  resource_id   = aws_api_gateway_resource.startglue.id
  http_method   = "ANY"
  authorization = "NONE"
}

/* Lambda Proxy Integrations */
resource "aws_api_gateway_integration" "records" {
  rest_api_id = aws_api_gateway_rest_api.api.id
  resource_id = aws_api_gateway_resource.records.id
  http_method = aws_api_gateway_method.records.http_method

  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.records.invoke_arn
}

resource "aws_api_gateway_integration" "processobject" {
  rest_api_id = aws_api_gateway_rest_api.api.id
  resource_id = aws_api_gateway_resource.processobject.id
  http_method = aws_api_gateway_method.processobject.http_method

  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.processobject.invoke_arn
}

resource "aws_api_gateway_integration" "startglue" {
  rest_api_id = aws_api_gateway_rest_api.api.id
  resource_id = aws_api_gateway_resource.startglue.id
  http_method = aws_api_gateway_method.startglue.http_method

  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.startglue.invoke_arn
}

/* Lambda Permissions */
resource "aws_lambda_permission" "records" {
  statement_id = "AllowRecords"

  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.records.function_name

  principal  = "apigateway.amazonaws.com"
  source_arn = "${aws_api_gateway_rest_api.api.execution_arn}/*/*"
}

resource "aws_lambda_permission" "processobject" {
  statement_id = "AllowProcessObject"

  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.processobject.function_name

  principal  = "apigateway.amazonaws.com"
  source_arn = "${aws_api_gateway_rest_api.api.execution_arn}/*/*"
}

resource "aws_lambda_permission" "startglue" {
  statement_id = "AllowStartGlue"

  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.startglue.function_name

  principal  = "apigateway.amazonaws.com"
  source_arn = "${aws_api_gateway_rest_api.api.execution_arn}/*/*"
}

/* API Deployment */
resource "aws_api_gateway_deployment" "api" {
  rest_api_id = aws_api_gateway_rest_api.api.id

  depends_on = [
    aws_api_gateway_integration.records,
    aws_api_gateway_integration.processobject,
    aws_api_gateway_integration.startglue
  ]

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_api_gateway_stage" "dev" {
  deployment_id = aws_api_gateway_deployment.api.id
  rest_api_id   = aws_api_gateway_rest_api.api.id
  stage_name    = "dev"
}