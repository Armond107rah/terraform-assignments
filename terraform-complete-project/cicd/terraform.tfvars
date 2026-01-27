aws_region         = "us-east-1"
project_name       = "terraform-project"
git_repository_name = "Armond107rah/python-app"
ecs_cluster_name   = "terraform-project-cluster"
ecs_service_name   = "terraform-project-service"
ecr_repository_url = "476219038755.dkr.ecr.us-east-1.amazonaws.com/python-front-end"
container_name     = "python-front-end"
desired_task_count = 1

# Optional override; if null a bucket named "${project_name}-cicd-artifacts" will be created
artifact_bucket_name = null

# Provided GitHub connection defaults already set; override if needed
github_connection_arn  = "arn:aws:codeconnections:us-east-1:476219038755:connection/ac3e40cb-3d64-4678-970c-13f8c195b164"
github_connection_name = "my-github-connection-2"

# Ubuntu-based CodeBuild image (Standard 7.0 is Ubuntu)
codebuild_image = "aws/codebuild/standard:7.0"
