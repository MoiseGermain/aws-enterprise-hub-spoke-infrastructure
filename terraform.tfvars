aws_region = "us-east-1"

availability_zones = ["us-east-1a", "us-east-1b"]

# VPC CIDRs
hub_cidr    = "10.0.0.0/16"
spoke1_cidr = "10.1.0.0/16"
spoke2_cidr = "10.2.0.0/16"

# Hub VPC Subnets
hub_public_subnets  = ["10.0.1.0/24", "10.0.2.0/24"]
hub_private_subnets = ["10.0.3.0/24", "10.0.4.0/24"]

# Spoke 1 VPC Subnets
spoke1_public_subnets  = ["10.1.1.0/24", "10.1.2.0/24"]
spoke1_private_subnets = ["10.1.3.0/24", "10.1.4.0/24"]

# Spoke 2 VPC Subnets
spoke2_public_subnets  = ["10.2.1.0/24", "10.2.2.0/24"]
spoke2_private_subnets = ["10.2.3.0/24", "10.2.4.0/24"]

# ALB Certificate ARN
alb_certificate_arn = "arn:aws:acm:us-east-1:123456789012:certificate/your-alb-cert"

# WAF
waf_name = "phase3-waf"

# Tags
tags = {
  Project = "Phase3Networking"
  Owner   = "Moise"
}
