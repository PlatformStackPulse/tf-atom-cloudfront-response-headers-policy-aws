resource "aws_cloudfront_response_headers_policy" "this" {
  count = module.this.enabled ? 1 : 0

  name    = module.this.id
  comment = var.comment

  dynamic "security_headers_config" {
    for_each = var.security_headers_enabled ? [1] : []
    content {
      content_type_options {
        override = true
      }
      frame_options {
        frame_option = var.frame_option
        override     = true
      }
      referrer_policy {
        referrer_policy = var.referrer_policy
        override        = true
      }
      strict_transport_security {
        access_control_max_age_sec = var.hsts_max_age
        include_subdomains         = true
        preload                    = true
        override                   = true
      }
      content_security_policy {
        content_security_policy = var.content_security_policy
        override                = true
      }
    }
  }

  dynamic "custom_headers_config" {
    for_each = length(var.custom_headers) > 0 ? [1] : []
    content {
      dynamic "items" {
        for_each = var.custom_headers
        content {
          header   = items.value.header
          value    = items.value.value
          override = lookup(items.value, "override", true)
        }
      }
    }
  }
}
