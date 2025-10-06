region              = "eu-west-1"
app_name            = "sample-webapp-nonprod"
instance_type       = "t3.small"
desired_capacity    = 2
min_size            = 2
max_size            = 4
vpc_cidr            = "10.20.0.0/16"
public_subnet_cidrs = ["10.20.1.0/24", "10.20.2.0/24"]
admin_cidr          = "203.0.113.25/32" # Replace with your office/public IP
app_image_tag       = "nonprod"
tags = {
  Environment = "nonprod"
  Owner       = "team-nonprod"
}
