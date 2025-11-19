# Security Group for Public Bastion Host
module "allowssh" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "5.3.1"

  name        = "allowssh"
  description = "Security Group with SSH port open"
  vpc_id      = module.vpc.vpc_id
  # Ingress Rules & CIDR Blocks
  ingress_rules       = ["ssh-tcp"]
  ingress_cidr_blocks = ["0.0.0.0/0"]
  # Egress Rule - all-all open
  egress_rules = ["all-all"]
  tags         = local.common_tags
}
