module "networking" {
  source = "./modules/networking"

  vpc_cidr            = var.vpc_cidr
  project_name        = var.project_name
  environment         = var.environment
  public_subnet_cidrs = var.public_subnet_cidrs
  admin_ip            = var.admin_ip
}

module "compute" {
  source = "./modules/compute"

  ami_id            = var.ami_id
  instance_type     = var.instance_type
  project_name      = var.project_name
  environment       = var.environment
  subnet_id         = module.networking.public_subnet_ids[0]
  security_group_id = module.networking.security_group_id
}