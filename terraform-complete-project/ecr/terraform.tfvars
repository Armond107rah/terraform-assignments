repository_name = "python-front-end"

image_tag_mutability = "MUTABLE"

scan_on_push = true

encryption_type = "AES256"

# Optional: Uncomment and configure if needed
# lifecycle_policy = jsonencode({
#   rules = [
#     {
#       rulePriority = 1
#       description  = "Keep last 10 images"
#       selection = {
#         tagStatus     = "any"
#         countType     = "imageCountMoreThan"
#         countNumber   = 10
#       }
#       action = {
#         type = "expire"
#       }
#     }
#   ]
# })

# repository_policy = null
