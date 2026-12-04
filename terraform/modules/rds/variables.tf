variable "project_name" {
  type = string
}

variable "subnet_ids" {
  type = list(string)
}

variable "vpc_id" {
  type = string
}

variable "node_sg_id" {
  type = string
}

variable "db_username" {
  type    = string
  default = "appadmin"
}