# AWS Region
variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "availability_zones" {
  type        = list(string)
  description = "List of availability zones to use for subnets"
}

# VPCs
variable "hub_cidr" { type = string }
variable "spoke1_cidr" { type = string }
variable "spoke2_cidr" { type = string }

# ALB
variable "alb_certificate_arn" { type = string }

# CloudFront
variable "cf_certificate_arn" {
  type    = string
  default = null
}

# WAF
variable "waf_name" { type = string }
variable "waf_scope" {
  type    = string
  default = "CLOUDFRONT"
}
variable "enable_waf" {
  type    = bool
  default = true
}

# Hub VPC subnets
variable "hub_public_subnets" {
  type = list(string)
}

variable "hub_private_subnets" {
  type = list(string)
}

# Spoke 1 VPC subnets
variable "spoke1_public_subnets" {
  type = list(string)
}

variable "spoke1_private_subnets" {
  type = list(string)
}

# Spoke 2 VPC subnets
variable "spoke2_public_subnets" {
  type = list(string)
}

variable "spoke2_private_subnets" {
  type = list(string)
}

# Tags
variable "tags" {
  type    = map(string)
  default = {}
}
