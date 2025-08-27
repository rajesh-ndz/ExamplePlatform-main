# Region / env
region   = "us-east-1"
env      = "stage"
env_name = "stage" # keep equal to env unless you need different formatting

# Network
vpc_name = "stage-vpc"
vpc_cidr = "10.0.0.0/16"

# Must exist in us-east-1 for your account
availability_zones = [
  "us-east-1a",
  "us-east-1b",
  "us-east-1c",
  "us-east-1d",
]

# EC2 AMI (replace with a real AMI in us-east-1)
ami_id = "ami-xxxxxxxx"

# Optional global tags
global_tags = {
  Environment = "stage"
}
