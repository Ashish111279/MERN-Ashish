variable "aws_region" {
  description = "AWS region for deployment"
  type        = string
  default     = "us-east-1"
}

variable "vpc_cidr" {
  description = "CIDR for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR for the public subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  description = "CIDR for the private subnet"
  type        = string
  default     = "10.0.2.0/24"
}

variable "admin_cidr" {
  description = "CIDR block allowed to SSH into the instances. Use your public IP in the format x.x.x.x/32."
  type        = string
  default     = "0.0.0.0/0"
}

variable "key_name" {
  description = "The name of the existing EC2 key pair"
  type        = string
}

variable "web_instance_type" {
  description = "Instance type for the public web server"
  type        = string
  default     = "t3.micro"
}

variable "db_instance_type" {
  description = "Instance type for the private database server"
  type        = string
  default     = "t3.micro"
}
