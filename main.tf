provider "aws" {
  region = var.region
}

variable "region" {
  description = "AWS region"
  type        = string
}

variable "subnet_cidr_block" {
  description = "subnet cidr block"  
  type        = string
}

variable "environment" {
  description = "deployment environment"
  type        = string
}

variable "vpc_cidr_block" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "availability_zone" {
  description = "Availability zone for resources"
  type        = string
}

resource "aws_vpc" "development-vpc" {
  cidr_block = var.vpc_cidr_block

  tags = {
    Name = var.environment
  }
}

resource "aws_subnet" "dev-subnet-1" {
  vpc_id            = aws_vpc.development-vpc.id
  cidr_block        = var.subnet_cidr_block
  availability_zone = var.availability_zone

  tags = {
    Name = "subnet-1-dev"
  }
}