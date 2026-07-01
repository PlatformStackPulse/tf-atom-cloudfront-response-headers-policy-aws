# -----------------------------------------------------------------------------
# Module-Specific Variables
#
# Note: Standard labeling variables (enabled, namespace, tenant, environment,
# stage, name, delimiter, attributes, tags, label_order, etc.) are provided
# by context.tf via the tf-label module.
# -----------------------------------------------------------------------------

variable "comment" {
  description = "Comment describing the response headers policy."
  type        = string
  default     = null
}

variable "cors_config" {
  description = "CORS configuration for the response headers policy. Set to null to omit CORS handling."
  type = object({
    access_control_allow_credentials = bool
    access_control_allow_headers     = list(string)
    access_control_allow_methods     = list(string)
    access_control_allow_origins     = list(string)
    access_control_expose_headers    = optional(list(string), [])
    access_control_max_age_sec       = optional(number, 600)
    origin_override                  = optional(bool, true)
  })
  default = null
}

variable "enable_security_headers" {
  description = "Whether to attach the managed security_headers_config block (HSTS, X-Content-Type-Options, frame options, referrer policy)."
  type        = bool
  default     = true
}

variable "hsts_max_age_sec" {
  description = "Strict-Transport-Security max-age in seconds."
  type        = number
  default     = 31536000
}

variable "hsts_include_subdomains" {
  description = "Whether the HSTS includeSubDomains directive is set."
  type        = bool
  default     = true
}

variable "hsts_preload" {
  description = "Whether the HSTS preload directive is set."
  type        = bool
  default     = true
}

variable "frame_option" {
  description = "X-Frame-Options value (DENY or SAMEORIGIN)."
  type        = string
  default     = "DENY"

  validation {
    condition     = contains(["DENY", "SAMEORIGIN"], var.frame_option)
    error_message = "frame_option must be either DENY or SAMEORIGIN."
  }
}

variable "referrer_policy" {
  description = "Referrer-Policy header value."
  type        = string
  default     = "strict-origin-when-cross-origin"
}

variable "custom_headers" {
  description = "Custom response headers to add to the policy."
  type = list(object({
    header   = string
    value    = string
    override = optional(bool, true)
  }))
  default = []
}
