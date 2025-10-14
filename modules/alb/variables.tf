variable "alb_name" {
  type        = string
  description = "Name of the Application Load Balancer"
}

variable "subnet_ids" {
  type        = list(string)
  description = "List of subnet IDs to attach the ALB"
}

variable "security_group_ids" {
  type        = list(string)
  description = "Security groups to associate with the ALB"
}

variable "tags" {
  type    = map(string)
  default = {}
}
