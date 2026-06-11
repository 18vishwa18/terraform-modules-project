provider "aws" {
  region = "ap-south-1"
}

module "vpc" {
  source     = "./modules/vpc"
  cidr_block = var.vpc_cider_block
}
module "ec2" {
  source        = "./modules/ec2-instance"
  ami           = var.ami
  instance_type = var.instance.type
  subnet_id     = module.vpc.public_subnet_id
}
module "s3" {
  source      = "./modles/s3-bucket"
  bucket_name = "bucket-project-vishwa"
}

