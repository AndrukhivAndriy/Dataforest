module "allow_mysql_internal" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "5.2.0"

  name        = "allow-mysql-internal"
  description = "Security Group with MySQL port open for internal network"
  vpc_id      = module.vpc.vpc_id

  ingress_rules       = ["mysql-tcp"]
  ingress_cidr_blocks = ["10.0.0.0/16"]

  egress_rules = ["all-all"]

  tags = local.common_tags
}
