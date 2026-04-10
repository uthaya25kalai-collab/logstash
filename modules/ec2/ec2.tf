#create an ec2 with ubuntu v22.x and install required package for logstash[ELK]
resource "aws_instance" "logstash" {
  ami = var.ami
  instance_type = var.instance_type
  key_name = var.key_name
  subnet_id = var.subnet_id
  vpc_security_group_ids = var.vpc_security_group_ids
  associate_public_ip_address = var.associate_public_ip_address
  availability_zone = var.availability_zone

  root_block_device {
    volume_type = var.root_volume_type
    volume_size = var.root_volume_size
  }

  tags = var.tags
}