# -----------------------------
# VPCs
# -----------------------------
module "hub_vpc" {
  source             = "./modules/vpc"
  vpc_name           = "hub-vpc"
  vpc_cidr           = var.hub_cidr
  public_subnets     = var.hub_public_subnets
  private_subnets    = var.hub_private_subnets
  availability_zones = var.availability_zones
  tags               = var.tags
}

module "spoke1_vpc" {
  source             = "./modules/vpc"
  vpc_name           = "spoke1-vpc"
  vpc_cidr           = var.spoke1_cidr
  public_subnets     = var.spoke1_public_subnets
  private_subnets    = var.spoke1_private_subnets
  availability_zones = var.availability_zones
  tags               = var.tags
}

module "spoke2_vpc" {
  source             = "./modules/vpc"
  vpc_name           = "spoke2-vpc"
  vpc_cidr           = var.spoke2_cidr
  public_subnets     = var.spoke2_public_subnets
  private_subnets    = var.spoke2_private_subnets
  availability_zones = var.availability_zones
  tags               = var.tags
}

# -----------------------------
# Transit Gateway
# -----------------------------
module "tgw" {
  source            = "./modules/tgw"
  hub_vpc_id        = module.hub_vpc.vpc_id
  spoke1_vpc_id     = module.spoke1_vpc.vpc_id
  spoke2_vpc_id     = module.spoke2_vpc.vpc_id
  hub_subnet_ids    = module.hub_vpc.public_subnet_ids
  spoke1_subnet_ids = module.spoke1_vpc.private_subnet_ids
  spoke2_subnet_ids = module.spoke2_vpc.private_subnet_ids
  tags              = var.tags
}

# -----------------------------
# ALB Security Group (root)
# -----------------------------
resource "aws_security_group" "alb" {
  name        = "alb-sg"
  description = "Security group for ALB"
  vpc_id      = module.spoke1_vpc.vpc_id

  ingress {
    description = "Allow HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = var.tags
}

# -----------------------------
# ALB
# -----------------------------
module "alb" {
  source             = "./modules/alb"
  alb_name           = "app-load-balancer"
  subnet_ids         = module.spoke1_vpc.public_subnet_ids
  security_group_ids = [aws_security_group.alb.id]
  tags               = var.tags
}

# HTTP 80 -> redirect to HTTPS
resource "aws_lb_listener" "http" {
  load_balancer_arn = module.alb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type = "redirect"
    redirect {
      port        = "443"
      protocol    = "HTTPS"
      status_code = "HTTP_301"
    }
  }
}

# HTTPS 443 -> fixed 200 (no targets yet)
resource "aws_lb_listener" "https" {
  load_balancer_arn = module.alb.arn
  port              = 443
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-TLS13-1-2-2021-06"
  certificate_arn   = var.alb_certificate_arn

  default_action {
    type = "fixed-response"
    fixed_response {
      content_type = "text/plain"
      message_body = "ALB up via HTTPS"
      status_code  = "200"
    }
  }
}

# -----------------------------
# WAF
# -----------------------------
module "waf" {
  source = "./modules/waf"
  name   = var.waf_name
  scope  = var.waf_scope
  tags   = var.tags
}

# ----------------------------- CloudFront -----------------------------
module "cloudfront" {
  source          = "./modules/cloudfront"
  alb_dns_name    = module.alb.dns_name
  certificate_arn = var.cf_certificate_arn # may be null; see variables.tf
  waf_acl_arn     = module.waf.arn
  tags            = var.tags
}
