variable "cluster_name" {
  description = "Name of the ECS cluster"
  type        = string
}

variable "enable_container_insights" {
  description = "Enable CloudWatch Container Insights for the cluster"
  type        = bool
  default     = true
}

variable "execute_command_logging" {
  description = "The execute command logging configuration"
  type        = string
  default     = "DEFAULT"

  validation {
    condition     = contains(["DEFAULT", "OVERRIDE", "NONE"], var.execute_command_logging)
    error_message = "execute_command_logging must be DEFAULT, OVERRIDE, or NONE."
  }
}

variable "log_retention_days" {
  description = "Number of days to retain logs in CloudWatch"
  type        = number
  default     = 7
}

variable "create_cluster_log_group" {
  description = "Whether to create a CloudWatch log group for the cluster"
  type        = bool
  default     = false
}

variable "capacity_providers" {
  description = "List of short names of one or more capacity providers to associate with the cluster"
  type        = list(string)
  default     = ["FARGATE", "FARGATE_SPOT"]
}

variable "default_capacity_provider_strategy" {
  description = "The default capacity provider strategy for the cluster"
  type = list(object({
    capacity_provider = string
    weight            = number
    base              = optional(number)
  }))
  default = [
    {
      capacity_provider = "FARGATE"
      weight            = 1
    }
  ]
}

# --- Networking & Load Balancer variables (isolated) ---
variable "vpc_id" {
  description = "VPC ID for ALB and ECS service"
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnet IDs for ALB"
  type        = list(string)
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for ECS tasks"
  type        = list(string)
}

variable "allow_cidr_blocks" {
  description = "CIDR blocks allowed to access ALB"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "alb_listener_port" {
  description = "Port for ALB listener"
  type        = number
  default     = 80
}

variable "alb_internal" {
  description = "Whether ALB is internal"
  type        = bool
  default     = false
}

variable "enable_deletion_protection" {
  description = "Enable deletion protection for ALB"
  type        = bool
  default     = false
}

variable "enable_http2" {
  description = "Enable HTTP/2 for ALB"
  type        = bool
  default     = true
}

variable "enable_cross_zone_load_balancing" {
  description = "Enable cross-zone load balancing for ALB"
  type        = bool
  default     = true
}

variable "target_group_port" {
  description = "Port for target group"
  type        = number
  default     = 3000
}

variable "target_group_protocol" {
  description = "Protocol for target group"
  type        = string
  default     = "HTTP"
}

variable "target_type" {
  description = "Target type for target group"
  type        = string
  default     = "ip"
}

variable "health_check_enabled" {
  description = "Enable health checks"
  type        = bool
  default     = true
}

variable "health_check_healthy_threshold" {
  description = "Healthy threshold for target group"
  type        = number
  default     = 2
}

variable "health_check_unhealthy_threshold" {
  description = "Unhealthy threshold for target group"
  type        = number
  default     = 2
}

variable "health_check_timeout" {
  description = "Timeout for health check"
  type        = number
  default     = 5
}

variable "health_check_interval" {
  description = "Interval for health check"
  type        = number
  default     = 30
}

variable "health_check_path" {
  description = "Path for health check"
  type        = string
  default     = "/"
}

variable "health_check_protocol" {
  description = "Protocol for health check"
  type        = string
  default     = "HTTP"
}

variable "health_check_matcher" {
  description = "Matcher for health check"
  type        = string
  default     = "200"
}

variable "deregistration_delay" {
  description = "Deregistration delay for target group"
  type        = number
  default     = 300
}

variable "http_listener_action_type" {
  description = "Default action type for HTTP listener"
  type        = string
  default     = "forward"
}

# --- Task & Service variables (isolated) ---
variable "service_name" {
  description = "Name of ECS service"
  type        = string
}

variable "container_name" {
  description = "Container name"
  type        = string
}

variable "container_image" {
  description = "ECR image URI"
  type        = string
}

variable "container_port" {
  description = "Container port"
  type        = number
  default     = 3000
}

variable "container_protocol" {
  description = "Container protocol"
  type        = string
  default     = "tcp"
}

variable "desired_count" {
  description = "Desired task count"
  type        = number
  default     = 1
}

variable "cpu" {
  description = "Fargate CPU units"
  type        = number
  default     = 512
}

variable "memory" {
  description = "Fargate memory (MB)"
  type        = number
  default     = 1024
}

variable "network_mode" {
  description = "ECS task network mode"
  type        = string
  default     = "awsvpc"
}

variable "requires_compatibilities" {
  description = "Task compatibilities"
  type        = list(string)
  default     = ["FARGATE"]
}

variable "launch_type" {
  description = "Launch type"
  type        = string
  default     = "FARGATE"
}

variable "task_role_arn" {
  description = "Optional IAM role ARN for task"
  type        = string
  default     = null
}

variable "assign_public_ip" {
  description = "Assign public IP to tasks"
  type        = bool
  default     = false
}

variable "environment_variables" {
  description = "Environment variables for container"
  type = list(object({
    name  = string
    value = string
  }))
  default = []
}

variable "aws_region" {
  description = "AWS region for logs"
  type        = string
  default     = "us-east-1"
}

variable "enable_execute_command" {
  description = "Enable ECS exec"
  type        = bool
  default     = false
}

variable "deployment_maximum_percent" {
  description = "Maximum percent for deployment"
  type        = number
  default     = 200
}

variable "deployment_minimum_healthy_percent" {
  description = "Minimum healthy percent for deployment"
  type        = number
  default     = 100
}

variable "health_check_grace_period_seconds" {
  description = "Grace period for target group health checks"
  type        = number
  default     = 60
}
