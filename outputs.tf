#####################################################
# Root outputs.tf - Phase 3 Advanced Networking Infra
#####################################################

# -----------------------------
# VPC Outputs
# -----------------------------
output "hub_vpc_id" {
  value = module.hub_vpc.vpc_id
}

output "hub_public_subnet_ids" {
  value = module.hub_vpc.public_subnet_ids
}

output "hub_private_subnet_ids" {
  value = module.hub_vpc.private_subnet_ids
}

output "spoke1_vpc_id" {
  value = module.spoke1_vpc.vpc_id
}

output "spoke1_public_subnet_ids" {
  value = module.spoke1_vpc.public_subnet_ids
}

output "spoke1_private_subnet_ids" {
  value = module.spoke1_vpc.private_subnet_ids
}

output "spoke2_vpc_id" {
  value = module.spoke2_vpc.vpc_id
}

output "spoke2_public_subnet_ids" {
  value = module.spoke2_vpc.public_subnet_ids
}

output "spoke2_private_subnet_ids" {
  value = module.spoke2_vpc.private_subnet_ids
}

# -----------------------------
# Transit Gateway Outputs
# -----------------------------
output "tgw_id" {
  value = module.tgw.tgw_id
}

output "tgw_arn" {
  value = module.tgw.tgw_arn
}

# -----------------------------
# ALB Outputs
# -----------------------------
output "alb_dns_name" {
  value = module.alb.dns_name
}

output "alb_arn" {
  value = module.alb.arn
}

output "alb_security_group_id" {
  value = aws_security_group.alb.id
}

# -----------------------------
# WAF Outputs
# -----------------------------
output "waf_arn" {
  value = module.waf.arn
}

# -----------------------------
# CloudFront Outputs
# -----------------------------
output "cloudfront_distribution_id" {
  value = module.cloudfront.cloudfront_distribution_id
}

output "cloudfront_domain_name" {
  value = module.cloudfront.cloudfront_domain_name
}
