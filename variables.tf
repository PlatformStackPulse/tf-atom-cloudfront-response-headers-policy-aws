variable "comment" {
  description = "Comment for the response headers policy"
  type        = string
  default     = null
}

variable "security_headers_enabled" {
  description = "Whether to enable security headers"
  type        = bool
  default     = true
}

variable "frame_option" {
  description = "X-Frame-Options value (DENY, SAMEORIGIN)"
  type        = string
  default     = "DENY"
}

variable "referrer_policy" {
  description = "Referrer-Policy value"
  type        = string
  default     = "strict-origin-when-cross-origin"
}

variable "hsts_max_age" {
  description = "HSTS max-age in seconds"
  type        = number
  default     = 31536000
}

variable "content_security_policy" {
  description = "Content-Security-Policy header value"
  type        = string
  default     = "default-src 'self'"
}

variable "custom_headers" {
  description = "List of custom response headers"
  type = list(object({
    header   = string
    value    = string
    override = optional(bool, true)
  }))
  default = []
}
