region           = "eu-central-1"
aws_profile      = "dataforest-task"
vpc_cidr         = "10.0.0.0/16"
azs              = ["eu-central-1a", "eu-central-1b"]
public_subnets   = ["10.0.101.0/24", "10.0.102.0/24"]
private_subnets  = ["10.0.1.0/24", "10.0.2.0/24"]
database_subnets = ["10.0.10.0/24", "10.0.20.0/24"]
