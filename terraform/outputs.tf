output "cluster_name" {
  value = module.eks.cluster_name
}

output "cluster_endpoint" {
  value = module.eks.cluster_endpoint
}

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "rds_endpoint" {
  value = module.rds.db_endpoint
}

output "rds_username" {
  value = module.rds.db_username
}

output "rds_password" {
  value     = module.rds.db_password
  sensitive = true
}
