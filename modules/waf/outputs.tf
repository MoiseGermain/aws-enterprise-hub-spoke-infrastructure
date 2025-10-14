output "arn" {
  value       = aws_wafv2_web_acl.this.arn
  description = "The ARN of the WAF"
}
