module "vpc" {
  source = "./modules/vpc"

  project_name = var.project_name
}

module "eks" {
  source = "./modules/eks"

  cluster_name = var.cluster_name
  subnet_ids   = module.vpc.private_subnet_ids
  node_sg_id   = module.vpc.node_sg_id
}

module "rds" {
  source = "./modules/rds"

  project_name = var.project_name
  subnet_ids   = module.vpc.private_subnet_ids
  vpc_id       = module.vpc.vpc_id
  node_sg_id   = module.vpc.node_sg_id
  db_username  = var.db_username

  depends_on = [module.eks]
}