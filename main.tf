resource "aws_cloudfront_response_headers_policy" "this" {
  count = module.this.enabled ? 1 : 0

  name    = module.this.id
  comment = var.comment

  dynamic "cors_config" {
    for_each = var.cors_config != null ? [var.cors_config] : []
    content {
      access_control_allow_credentials = cors_config.value.access_control_allow_credentials
      origin_override                  = cors_config.value.origin_override

      access_control_allow_headers {
        items = cors_config.value.access_control_allow_headers
      }

      access_control_allow_methods {
        items = cors_config.value.access_control_allow_methods
      }

      access_control_allow_origins {
        items = cors_config.value.access_control_allow_origins
      }

      dynamic "access_control_expose_headers" {
        for_each = length(cors_config.value.access_control_expose_headers) > 0 ? [1] : []
        content {
          items = cors_config.value.access_control_expose_headers
        }
      }

      access_control_max_age_sec = cors_config.value.access_control_max_age_sec
    }
  }

  dynamic "security_headers_config" {
    for_each = var.enable_security_headers ? [1] : []
    content {
      strict_transport_security {
        access_control_max_age_sec = var.hsts_max_age_sec
        include_subdomains         = var.hsts_include_subdomains
        preload                    = var.hsts_preload
        override                   = true
      }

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
          override = items.value.override
        }
      }
    }
  }
}
