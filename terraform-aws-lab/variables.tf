variable "region" {
  description = "AWS region có default VPC và EC2 Key Pair"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "Loại EC2 tương thích với AMI và quyền lợi của tài khoản AWS"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "AMI Amazon Linux 2023 x86_64 hợp lệ trong region đã chọn"
  type        = string

  validation {
    condition     = can(regex("^ami-[0-9a-f]{8,17}$", var.ami_id))
    error_message = "AMI phải có dạng ami- theo sau bởi ID hệ thập lục phân."
  }
}

variable "key_name" {
  description = "Tên EC2 Key Pair đã tồn tại trong region, không phải nội dung private key"
  type        = string
}

variable "ssh_cidr" {
  description = "Địa chỉ IPv4 công cộng của máy thực hành, có hậu tố /32"
  type        = string

  validation {
    condition     = can(cidrnetmask(var.ssh_cidr)) && endswith(var.ssh_cidr, "/32")
    error_message = "Giới hạn SSH đến một IPv4 duy nhất bằng CIDR /32."
  }
}

variable "s3_bucket_prefix" {
  description = "Tiền tố S3 dạng chữ thường, số và dấu gạch nối"
  type        = string
  default     = "devops-lab03"

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9-]{1,51}[a-z0-9]$", var.s3_bucket_prefix))
    error_message = "Tiền tố phải dài 3 đến 53 ký tự, đầu và cuối là chữ thường hoặc số."
  }
}

variable "environment" {
  description = "Giá trị nhãn Environment"
  type        = string
  default     = "dev"
}
