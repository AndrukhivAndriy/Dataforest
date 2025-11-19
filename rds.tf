module "rds" {
  source  = "terraform-aws-modules/rds/aws"
  version = "6.13.0"
  depends_on = [
    module.vpc,
    module.allow_mysql_internal,
  ]
  identifier                  = "datatree-mariadb"
  engine                      = "mariadb"
  family                      = var.family_mariadb
  major_engine_version        = var.engine_mariadb_version
  manage_master_user_password = false
  engine_version              = var.engine_mariadb_version
  instance_class              = var.instance_mariadb_type
  allocated_storage           = var.instance_mariadb_storage
  #db_name                             = data.hcp_vault_secrets_app.ssh_keys.secrets["database"]
  username                            = "datatree"
  password                            = "datatree"
  port                                = var.mariadb_port
  iam_database_authentication_enabled = false
  apply_immediately                   = true
  vpc_security_group_ids              = [module.allow_mysql_internal.security_group_id]
  subnet_ids                          = module.vpc.database_subnets
  create_db_subnet_group              = false
  skip_final_snapshot                 = true
  db_subnet_group_name                = module.vpc.database_subnet_group_name
  parameter_group_name                = aws_db_parameter_group.custom.name

  maintenance_window      = "Mon:00:00-Mon:03:00"
  backup_window           = "03:00-06:00"
  backup_retention_period = 5
  multi_az                = false
  publicly_accessible     = false
  storage_encrypted       = true
  deletion_protection     = true

  tags = local.common_tags
}
#resource "aws_db_instance" "rds_replica_1" {
#  depends_on             = [module.rds]
#  identifier             = "datatree-mariadb-replica-1"
#  engine                 = "mariadb"
#  instance_class         = var.instance_mariadb_type
#  replicate_source_db    = module.rds.db_instance_identifier
#  publicly_accessible    = false
#  skip_final_snapshot    = true
#  vpc_security_group_ids = [module.allow_mysql_internal.security_group_id]
#  db_subnet_group_name   = module.rds.db_subnet_group_id
#  apply_immediately      = true
#  tags                   = local.common_tags
#  lifecycle {
#    prevent_destroy = true
#    ignore_changes = [
#      allocated_storage,
#      backup_retention_period,
#      engine_version,
#      storage_encrypted,
# db_subnet_group_name
#    ]
#  }
#}

resource "aws_db_parameter_group" "custom" {
  name   = "custom-mariadb-parameter-group"
  family = var.family_mariadb

  parameter {
    name  = "log_slow_query"
    value = "1"
  }

  parameter {
    name  = "log_slow_query_time"
    value = "2"
  }

  parameter {
    name  = "log_queries_not_using_indexes"
    value = "1"
  }

}
