#------------------------------------------ Global Variables --------------------------------------------------------#
project_name = "VT"
application  = "vt-app"
project      = "VT"
backup       = "NonProd"
owner        = "praveen.cherukuri@veen.com"
app_owner    = "praveen.cherukuri@veen.com"
description  = "This is a test EC2 instance created by Terraform module"

environment_code = "A1"
application_code = "TA"

required_vpc_name = "MANAGEMENT_VPC"
#------------------------------------------ SG Variables --------------------------------------------------------#
ingress_rules = [
  {
    protocol    = "tcp"
    from_port   = 22
    to_port     = 22
    cidr_ipv4   = "0.0.0.0/0"
    description = "SSH access"
  },
  {
    protocol    = "tcp"
    from_port   = 80
    to_port     = 80
    cidr_ipv4   = "0.0.0.0/0"
    description = "HTTP access"
  },
  {
    protocol    = "tcp"
    from_port   = 443
    to_port     = 443
    cidr_ipv4   = "0.0.0.0/0"
    description = "HTTPS access"
  }
]

egress_rules = [
  {
    protocol    = "-1"
    from_port   = 0
    to_port     = 0
    cidr_ipv4   = "0.0.0.0/0"
    description = "All outbound traffic"
  }
]