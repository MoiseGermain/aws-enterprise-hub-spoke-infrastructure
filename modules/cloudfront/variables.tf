variable "alb_dns_name" {
  type        = string
  description = "DNS name of the ALB to use as origin"
}

variable "waf_acl_arn" {
  type        = string
  default     = null
  description = "Optional WAF ARN to associate"
}

variable "certificate_arn" {
  type        = string
  description = "ACM certificate ARN for CloudFront distribution"
  default     = null
}

variable "tags" {
  type    = map(string)
  default = {}
}
