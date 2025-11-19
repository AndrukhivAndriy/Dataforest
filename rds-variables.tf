variable "engine_mariadb_version" {
  description = "MariaDB version"
  type        = string
  default     = "10.11"
}

variable "family_mariadb" {
  description = "MariaDB family"
  type        = string
  default     = "mariadb10.11"
}

variable "instance_mariadb_replica" {
  description = "MariaDB instance replica"
  type        = number
  default     = 1
}

variable "instance_mariadb_type" {
  description = "MariaDB instance"
  type        = string
  default     = "db.t3.medium"
}

variable "instance_mariadb_storage" {
  description = "MariaDB instance storage"
  type        = number
  default     = 200
}

variable "mariadb_port" {
  description = "mariadb port"
  type        = number
  default     = 3306
}
