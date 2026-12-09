output "instance_id" {
  description = "ID của EC2"
  value       = aws_instance.lab.id
}

output "instance_public_ip" {
  description = "IPv4 công cộng của EC2"
  value       = aws_instance.lab.public_ip
}

output "instance_public_dns" {
  description = "DNS công cộng của EC2"
  value       = aws_instance.lab.public_dns
}

output "bucket_name" {
  description = "Tên S3 bucket"
  value       = aws_s3_bucket.lab.bucket
}

output "bucket_arn" {
  description = "ARN của S3 bucket"
  value       = aws_s3_bucket.lab.arn
}

output "ssh_command" {
  description = "Lệnh SSH mẫu cho Amazon Linux 2023, dùng private key local"
  value       = "ssh -i <duong-dan-private-key> ec2-user@${aws_instance.lab.public_ip}"
}
