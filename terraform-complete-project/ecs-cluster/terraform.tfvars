cluster_name = "terraform-project-cluster"

enable_container_insights = true

execute_command_logging = "DEFAULT"

log_retention_days = 7

create_cluster_log_group = false

capacity_providers = ["FARGATE", "FARGATE_SPOT"]

default_capacity_provider_strategy = [
  {
    capacity_provider = "FARGATE"
    weight            = 1
  }
]

# --- Networking & Load Balancer values (isolated) ---
vpc_id             = "vpc-035b16f8caaf2b76e"
public_subnet_ids  = ["subnet-084d957dbe7951e1f", "subnet-0df615718799f5e9d"]
private_subnet_ids = ["subnet-08a4428bc3540c3ea", "subnet-01af20984262fabd7"]
allow_cidr_blocks  = ["0.0.0.0/0"]
alb_listener_port  = 80
alb_internal       = false
enable_deletion_protection      = false
enable_http2                    = true
enable_cross_zone_load_balancing = true
target_group_port     = 3000
target_group_protocol = "HTTP"
target_type           = "ip"
health_check_enabled             = true
health_check_healthy_threshold   = 2
health_check_unhealthy_threshold = 2
health_check_timeout             = 5
health_check_interval            = 30
health_check_path                = "/"
health_check_protocol            = "HTTP"
health_check_matcher             = "200"
deregistration_delay             = 300
http_listener_action_type        = "forward"

# --- Task & Service values (isolated) ---
service_name     = "terraform-project-service"
container_name   = "python-front-end"
container_image  = "476219038755.dkr.ecr.us-east-1.amazonaws.com/python-front-end:latest"
container_port   = 3000
container_protocol = "tcp"
desired_count    = 1
cpu              = 512
memory           = 1024
network_mode             = "awsvpc"
requires_compatibilities = ["FARGATE"]
launch_type               = "FARGATE"
task_role_arn             = null
assign_public_ip          = false
environment_variables = [
  # { name = "EXAMPLE_ENV", value = "value" }
]
aws_region = "us-east-1"
enable_execute_command = false
deployment_maximum_percent         = 200
deployment_minimum_healthy_percent = 100
health_check_grace_period_seconds  = 60
