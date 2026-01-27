variable "aws_region" {
  description = "AWS region for CICD resources"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name prefix"
  type        = string
}

variable "git_repository_name" {
  description = "GitHub repository in the format owner/repo"
  type        = string
}

variable "ecs_cluster_name" {
  description = "ECS cluster name"
  type        = string
}

variable "ecs_service_name" {
  description = "ECS service name"
  type        = string
}

variable "ecr_repository_url" {
  description = "ECR repository URI"
  type        = string
}

variable "container_name" {
  description = "Container name in task definition"
  type        = string
}

variable "desired_task_count" {
  description = "Desired task count for ECS service update"
  type        = number
}

variable "artifact_bucket_name" {
  description = "S3 bucket for CodePipeline artifacts (will be created)"
  type        = string
  default     = null
}

variable "github_connection_arn" {
  description = "CodeStar Connections ARN for GitHub"
  type        = string
  default     = "arn:aws:codeconnections:us-east-2:476219038755:connection/29c4ec9a-c22d-4f9c-8610-c1864a747996"
}

variable "github_connection_name" {
  description = "CodeStar connection name"
  type        = string
  default     = "my-github-connect"
}

variable "codebuild_compute_type" {
  description = "CodeBuild compute type"
  type        = string
  default     = "BUILD_GENERAL1_SMALL"
}

variable "codebuild_image" {
  description = "CodeBuild image"
  type        = string
  default     = "aws/codebuild/standard:7.0"
}

variable "codebuild_timeout" {
  description = "CodeBuild timeout in minutes"
  type        = number
  default     = 30
}
