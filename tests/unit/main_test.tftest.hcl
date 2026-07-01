# Unit Tests for tf-atom-cloudfront-response-headers-policy-aws
#
# These tests use a mock AWS provider — no real AWS calls are made.
# Run with:         terraform test -test-directory=tests/unit
# Run verbose:      terraform test -test-directory=tests/unit -verbose
# Run specific:     terraform test -test-directory=tests/unit -run "creates_when_enabled"
#
# NOTE: Under a mock provider, computed attributes (id, etag) are UNKNOWN at
# plan time, so assertions target plan-KNOWN values: the module-enabled flag,
# the tf-label id string, resource count, and input pass-throughs.

mock_provider "aws" {}

variables {
  # tf-label context
  namespace = "eg"
  stage     = "test"
  name      = "thing"

  # module inputs (valid sample values)
  comment                 = "unit-test response headers policy"
  enable_security_headers = true
  hsts_max_age_sec        = 63072000
  hsts_include_subdomains = true
  hsts_preload            = true
  frame_option            = "SAMEORIGIN"
  referrer_policy         = "no-referrer"

  cors_config = {
    access_control_allow_credentials = false
    access_control_allow_headers     = ["*"]
    access_control_allow_methods     = ["GET", "HEAD"]
    access_control_allow_origins     = ["https://example.com"]
    access_control_expose_headers    = ["X-Request-Id"]
    access_control_max_age_sec       = 300
    origin_override                  = true
  }

  custom_headers = [
    {
      header   = "X-Custom-Header"
      value    = "custom-value"
      override = true
    }
  ]
}

# ---------------------------------------------------------------------------
# Test: module creates the response headers policy when enabled
# ---------------------------------------------------------------------------
run "creates_when_enabled" {
  command = plan

  assert {
    condition     = output.enabled == true
    error_message = "enabled output should be true when the module is enabled"
  }

  assert {
    condition     = aws_cloudfront_response_headers_policy.this[0].name == "eg-test-thing"
    error_message = "policy name should equal the tf-label id 'eg-test-thing'"
  }

  assert {
    condition     = length(aws_cloudfront_response_headers_policy.this) == 1
    error_message = "exactly one response headers policy should be planned when enabled"
  }
}

# ---------------------------------------------------------------------------
# Test: inputs are forwarded to the resource
# ---------------------------------------------------------------------------
run "forwards_inputs" {
  command = plan

  assert {
    condition     = aws_cloudfront_response_headers_policy.this[0].comment == "unit-test response headers policy"
    error_message = "comment should be forwarded to the response headers policy"
  }

  assert {
    condition     = aws_cloudfront_response_headers_policy.this[0].security_headers_config[0].frame_options[0].frame_option == "SAMEORIGIN"
    error_message = "frame_option should be forwarded into the security_headers_config block"
  }

  assert {
    condition     = aws_cloudfront_response_headers_policy.this[0].cors_config[0].access_control_max_age_sec == 300
    error_message = "cors_config max age should be forwarded into the cors_config block"
  }
}

# ---------------------------------------------------------------------------
# Test: disabling the module creates no resources
# ---------------------------------------------------------------------------
run "disabled_creates_nothing" {
  command = plan

  variables {
    enabled = false
  }

  assert {
    condition     = length(aws_cloudfront_response_headers_policy.this) == 0
    error_message = "no response headers policy should be created when enabled = false"
  }

  assert {
    condition     = output.id == null
    error_message = "id output should be null when the module is disabled"
  }
}
