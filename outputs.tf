output "records_endpoint" {
  value = "${aws_api_gateway_stage.dev.invoke_url}/records"
}

output "processobject_endpoint" {
  value = "${aws_api_gateway_stage.dev.invoke_url}/processobject"
}

output "startglue_endpoint" {
  value = "${aws_api_gateway_stage.dev.invoke_url}/startglue"
}