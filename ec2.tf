#Region

provider "aws" {

  region = "us-east-1"

}


# key value pair

resource "aws_key_pair" "my-key-pair" {

  key_name   = "terra-automate-key"
  public_key = file("terra-auto-key.pub")
}


# VPC Default

resource "aws_default_vpc" "default" {
  tags = {
    Name = "Default VPC"
  }
}


# Security Group

resource "aws_security_group" "my_security_group" {

  name        = "terr_security_group"
  vpc_id      = aws_default_vpc.default.id # interpolation
  description = "this is Inbound and outbound rule for instance security group"

}


# Inbound rule

resource "aws_vpc_security_group_ingress_rule" "allow_http" {
  security_group_id = aws_security_group.my_security_group.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

resource "aws_vpc_security_group_ingress_rule" "allow_ssh" {
  security_group_id = aws_security_group.my_security_group.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}


# Outbound Rule

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic" {
  security_group_id = aws_security_group.my_security_group.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}


# EC2 Instance

resource "aws_instance" "my_instance" {

  count = 2

  ami = "ami-0ec10929233384c7f" # OS AMI ID

  instance_type = "t3.micro" # instance type

  key_name = aws_key_pair.my-key-pair.key_name # key pair

  vpc_security_group_ids = [aws_security_group.my_security_group.id] # VPC and security group

  # root storage (EBS)

  root_block_device {
    volume_size = 10
    volume_type = "gp3"
  }
  tags = {
    Name = "terra-auto-server" # Instance name
  }

}
