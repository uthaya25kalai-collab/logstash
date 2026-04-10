#declare value-key pair in tfvars for logstash server
ami = "ami-07216ac99dc46a187"
instance_type = "c7i-flex.large"
key_name = "UT-Lab"
vpc_security_group_ids = ["sg_mum_001"]
associate_public_ip_address = true
availability_zone = null
root_volume_type = "gp3"
root_volume_size = 20

tags = {
  Name = "logstash_svr"
  environment = "ut_testing"
  owner = "uthaya"
}
