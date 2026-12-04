variable "aws_region" {
  type    = string
  default = "ap-southeast-2"
}

variable "project_name" {
  type    = string
  default = "three-tier"
}

variable "cluster_name" {
  type    = string
  default = "three-tier-eks"
}

variable "db_username" {
  type    = string
  default = "appadmin"
}