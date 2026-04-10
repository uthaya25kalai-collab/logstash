module "network" {
  source = "../../modules/network"
}

module "logstash_svr" {
  source = "../../modules/ec2"

  ami = var.ami
  instance_type = var.instance_type
  key_name = var.key_name
  subnet_id = module.network.sub_pub_mum_001
  vpc_security_group_ids = [module.network.sg_mum_001_id]
  associate_public_ip_address = var.associate_public_ip_address
  availability_zone = var.availability_zone
  root_volume_type = var.root_volume_type
  root_volume_size = var.root_volume_size

  tags  = var.tags

}
