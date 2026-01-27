project_name = "terraform-project"

service_name = "terraform-project-service"

# ECS Cluster ID - Update with your cluster ID after creating the cluster
cluster_id = ""

container_name = "python-front-end"

# Container Image URI - Update with your ECR image URI
# Format: <account-id>.dkr.ecr.<region>.amazonaws.com/<repository-name>:<tag>
container_image = ""

# Application runs on port 3000
container_port = 3000

container_protocol = "tcp"

# VPC ID - Update with your VPC ID
vpc_id = ""

# Public subnet IDs for load balancer - Update with your public subnet IDs
public_subnet_ids = []

# Private subnet IDs for ECS service - Update with your private subnet IDs
private_subnet_ids = []

desired_count = 1

# Fargate CPU and Memory configurations
# Options: 256 (.25 vCPU), 512 (.5 vCPU), 1024 (1 vCPU), 2048 (2 vCPU), 4096 (4 vCPU)
cpu = 512

# Memory must be compatible with CPU:
# 256 CPU: 512-2048 MB
# 512 CPU: 1024-4096 MB
# 1024 CPU: 2048-8192 MB
# 2048 CPU: 4096-16384 MB
# 4096 CPU: 8192-30720 MB
memory = 1024

network_mode = "awsvpc"

requires_compatibilities = ["FARGATE"]

launch_type = "FARGATE"

# Execution Role ARN - Required for ECR image pull
# Create an IAM role with AmazonECSTaskExecutionRolePolicy and ECR read permissions
execution_role_arn = ""

task_role_arn = ""

# Set to false since deploying in private subnet
assign_public_ip = false

# Environment variables (optional)
environment_variables = []

# Health check configuration (optional)
# Uncomment and configure if needed
# health_check = {
#   command     = ["CMD-SHELL", "curl -f http://localhost:3000/ || exit 1"]
#   interval    = 30
#   timeout     = 5
#   retries     = 3
#   start_period = 60
# }

deployment_maximum_percent = 200

deployment_minimum_healthy_percent = 100

health_check_grace_period_seconds = 60

enable_execute_command = false

log_retention_days = 7

aws_region = "us-east-1"

# Load Balancer Configuration
allow_cidr_blocks = ["0.0.0.0/0"]

alb_internal = false

enable_deletion_protection = false

enable_http2 = true

enable_cross_zone_load_balancing = true

enable_access_logs = false

access_logs_bucket = ""

access_logs_prefix = ""

# Target group port - Application runs on port 3000
target_group_port = 3000

target_group_protocol = "HTTP"

target_type = "ip"

health_check_enabled = true

health_check_healthy_threshold = 2

health_check_unhealthy_threshold = 2

health_check_timeout = 5

health_check_interval = 30

# Health check path - Update if your app has a specific health check endpoint
health_check_path = "/"

health_check_protocol = "HTTP"

health_check_matcher = "200"

deregistration_delay = 300

create_http_listener = true

create_https_listener = false

http_listener_action_type = "forward"

ssl_policy = "ELBSecurityPolicy-TLS13-1-2-2021-06"

certificate_arn = ""
