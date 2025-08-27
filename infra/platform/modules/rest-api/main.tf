resource "aws_apigatewayv2_api" "this" {
  name          = var.name
  protocol_type = "HTTP"
}


# LAMBDA integration branch
resource "aws_apigatewayv2_integration" "lambda" {
  count                  = var.integration_mode == "lambda" ? 1 : 0
  api_id                 = aws_apigatewayv2_api.this.id
  integration_type       = "AWS_PROXY"
  integration_uri        = var.lambda_arn
  payload_format_version = "2.0"
}


resource "aws_lambda_permission" "apigw_invoke" {
  count         = var.integration_mode == "lambda" ? 1 : 0
  statement_id  = "AllowAPIGatewayInvoke"
  action        = "lambda:InvokeFunction"
  function_name = var.lambda_arn
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_apigatewayv2_api.this.execution_arn}/*/*"
}


# VPC LINK branch (HTTP proxy to private URI)
resource "aws_apigatewayv2_vpc_link" "this" {
  count              = var.integration_mode == "vpc_link" ? 1 : 0
  name               = "${var.name}-vpclink"
  security_group_ids = var.vpc_link_security_group_id == null ? [] : [var.vpc_link_security_group_id]
  subnet_ids         = var.vpc_link_subnet_ids
}


resource "aws_apigatewayv2_integration" "vpc" {
  count              = var.integration_mode == "vpc_link" ? 1 : 0
  api_id             = aws_apigatewayv2_api.this.id
  integration_type   = "HTTP_PROXY"
  connection_type    = "VPC_LINK"
  connection_id      = aws_apigatewayv2_vpc_link.this[0].id
  integration_method = "ANY"
  integration_uri    = var.private_integration_uri
}


# Route & Stage
resource "aws_apigatewayv2_route" "any" {
  api_id    = aws_apigatewayv2_api.this.id
  route_key = "ANY /{proxy+}"
  target    = var.integration_mode == "lambda" ? "integrations/${aws_apigatewayv2_integration.lambda[0].id}" : "integrations/${aws_apigatewayv2_integration.vpc[0].id}"
}


resource "aws_apigatewayv2_stage" "this" {
  api_id      = aws_apigatewayv2_api.this.id
  name        = var.stage_name
  auto_deploy = true
}
