module "allowhttp" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "5.3.1"

  name        = "allowhttp"
  description = "Security Group with http"
  vpc_id      = module.vpc.vpc_id
  # Ingress Rules & CIDR Blocks
  ingress_rules       = ["http-80-tcp"]
  ingress_cidr_blocks = ["0.0.0.0/0"]
  # Egress Rule - all-all open
  egress_rules = ["all-all"]
  tags         = local.common_tags
}
