variable "region" {
  type        = string
  default     = "ca-central-1"
  description = "Enter Your Region Name"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "project_name" {
  type    = string
  default = "netflix-api-gw"
}


variable "ami" {
  type        = string
  default     = "ami-0b1d7191abea32745"
  description = "Enter Your AMI ID"
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "Enter Your Instance Type"
}

/*
variable "bucket" {
  type        = string
  description = "Enter Bucket Name"
}
*/