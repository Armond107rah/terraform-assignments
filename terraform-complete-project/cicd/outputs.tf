output "artifact_bucket" {
  description = "CodePipeline artifact bucket"
  value       = aws_s3_bucket.artifacts.id
}

output "codebuild_project_name" {
  description = "CodeBuild project name"
  value       = aws_codebuild_project.docker_build.name
}

output "codepipeline_name" {
  description = "CodePipeline name"
  value       = aws_codepipeline.this.name
}
