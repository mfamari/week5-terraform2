#This is the code for the creating VPC

resource "aws_vpc" "main" {
  cidr_block       = "10.0.0.0/16"
//  instance_tenancy = "default"

  tags = {
    Name = "terraform-vpc"
    env = "Dev"
  }
}

#internet Gateway
resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "Terraform-IGW"
  }
}

#subnet for subnet 1
resource "aws_subnet" "public1" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "10.0.1.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "Terraform-public-sub1"
  }
}



#subnet for subnet 2
resource "aws_subnet" "public2" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "10.0.2.0/24"
  availability_zone = "us-east-1b"

  tags = {
    Name = "Terraform-public-sub2"
  }
}

#subnet for private subnet 1
resource "aws_subnet" "private1" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "10.0.3.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "Terraform-private-sub1"
  }
}



#subnet for private-subnet 2
resource "aws_subnet" "private2" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "10.0.4.0/24"
  availability_zone = "us-east-1b"

  tags = {
    Name = "Terraform-private-sub2"
  }
}