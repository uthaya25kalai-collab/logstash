#create vpc in mumbai region
resource "aws_vpc" "vpc_mum_001" {
  cidr_block = "30.0.0.0/22"
  enable_dns_support = true
  enable_dns_hostnames = true

  tags = {
    Name = "vpc_mum_001"
  }
}

#create an internet gateway for server access in mum region
resource "aws_internet_gateway" "igw_mum_001" {
  vpc_id = aws_vpc.vpc_mum_001.id

  tags = {
    Name = "igw_mum_001"
  }
}

#create subnet for internet access with 30 usable ip address in mum region
resource "aws_subnet" "sub_pub_mum_001" {
  vpc_id = aws_vpc.vpc_mum_001.id
  cidr_block = "30.0.1.0/27"
  map_public_ip_on_launch = true

  tags = {
    Name = "sub_pub_mum_001"
  }
}

#create route table for igw in mum region
resource "aws_route_table" "rt_pub_mum_001" {
  vpc_id = aws_vpc.vpc_mum_001.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id =  aws_internet_gateway.igw_mum_001.id
  }

  tags = {
    Name = "rt_pub_mum_001"
  }
}

#associate subnet with rt in mum region
resource "aws_route_table_association" "rt_asso_mum_001" {
  subnet_id = aws_subnet.sub_pub_mum_001.id
  route_table_id = aws_route_table.rt_pub_mum_001.id  
}
