output "enabled" {
  description = "Whether the module is enabled."
  value       = local.enabled
}

output "id" {
  description = "ID of the response headers policy."
  value       = try(aws_cloudfront_response_headers_policy.this[0].id, null)
}

output "etag" {
  description = "Current version (ETag) of the response headers policy."
  value       = try(aws_cloudfront_response_headers_policy.this[0].etag, null)
}

output "name" {
  description = "Name of the response headers policy (the tf-label ID)."
  value       = try(aws_cloudfront_response_headers_policy.this[0].name, null)
}
