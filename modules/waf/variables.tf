variable "name" {
  type        = string
  description = "Name of the WAF Web ACL"
}

variable "scope" {
  type        = string
  description = "Scope of the WAF (CLOUDFRONT or REGIONAL)"
  default     = "CLOUDFRONT"
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply"
  default     = {}
}
