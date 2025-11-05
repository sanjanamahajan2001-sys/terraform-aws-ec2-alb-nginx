module "vpc" {
  source       = "./modules/vpc"
  vpc_cidr     = "10.0.0.0/16"
  project_name = "terraform"
}

module "ec2" {
  source        = "./modules/ec2"
  subnet_id     = module.vpc.public_subnet_a_id
  instance_type = "t2.micro"
  key_name      = "test-key"
  public_sg_id  = module.vpc.public_sg_id
}

module "alb" {
  source             = "./modules/alb"
  vpc_id             = module.vpc.vpc_id
  subnet_id          = [module.vpc.public_subnet_a_id, module.vpc.public_subnet_b_id]
  public_sg_id       = module.vpc.public_sg_id
  target_instance_id = module.ec2.instance_id
}

