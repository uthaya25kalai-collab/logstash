resource "aws_security_group" "sg_mum_001" {
  name = "sg_mum_001"
  vpc_id = aws_vpc.vpc_mum_001.id

  ingress {
    description = "Allow open-ssh"
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow all outbound"
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}