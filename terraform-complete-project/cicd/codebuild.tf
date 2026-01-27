locals {
  artifacts_bucket_name = coalesce(var.artifact_bucket_name, "${var.project_name}-cicd-artifacts")
}

resource "aws_s3_bucket" "artifacts" {
  bucket = local.artifacts_bucket_name
  acl    = "private"

  versioning {
    enabled = true
  }

  tags = {
    Name = local.artifacts_bucket_name
  }
}

resource "aws_s3_bucket_public_access_block" "artifacts" {
  bucket                  = aws_s3_bucket.artifacts.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_codebuild_project" "docker_build" {
  name          = "${var.project_name}-codebuild"
  description   = "Build and push Docker image to ECR"
  service_role  = aws_iam_role.codebuild_role.arn
  build_timeout = var.codebuild_timeout

  artifacts {
    type = "CODEPIPELINE"
  }

  environment {
    compute_type                = var.codebuild_compute_type
    image                       = var.codebuild_image
    type                        = "LINUX_CONTAINER"
    privileged_mode             = true
    image_pull_credentials_type = "CODEBUILD"

    environment_variable {
      name  = "ECR_REPOSITORY"
      value = var.ecr_repository_url
    }

    environment_variable {
      name  = "CONTAINER_NAME"
      value = var.container_name
    }

    environment_variable {
      name  = "ECS_CLUSTER"
      value = var.ecs_cluster_name
    }

    environment_variable {
      name  = "ECS_SERVICE"
      value = var.ecs_service_name
    }

    environment_variable {
      name  = "DESIRED_COUNT"
      value = tostring(var.desired_task_count)
    }
  }

  source {
    type            = "CODEPIPELINE"
    buildspec       = file("${path.module}/buildspec.yml")
    git_clone_depth = 1
  }

  logs_config {
    cloudwatch_logs {
      group_name  = "/aws/codebuild/${var.project_name}"
      stream_name = "build"
    }
  }

  tags = {
    Project = var.project_name
  }
}
