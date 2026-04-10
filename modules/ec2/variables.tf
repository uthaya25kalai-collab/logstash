#creating default variables for ec2, declare value-key pair in tfvars 
variable "ami" { 
  type = string
}
variable "instance_type" {
  type = string
 }
variable "key_name" { 
  type = string
}
variable "subnet_id" {
  type = string
}
variable "vpc_security_group_ids" {
  type = list(string)
}
variable "associate_public_ip_address" { 
  type = bool
}
variable "availability_zone" {
  type = string
}
variable "root_volume_type" {
  type = string
}
variable "root_volume_size" {
  type = number
}
variable "tags" {
  type = map(string)
}