mock_provider "aws" {}

mock_provider "random" {
  mock_resource "random_id" {
    defaults = {
      hex = "0123abcd"
    }
  }
}

variables {
  ami_id   = "ami-00000000000000000"
  key_name = "mock-key"
  ssh_cidr = "192.0.2.10/32"
}

run "isolated_configuration" {
  command = apply

  assert {
    condition     = output.bucket_name == "devops-lab03-0123abcd"
    error_message = "Tên bucket phải dùng tiền tố và hậu tố ID ngẫu nhiên."
  }

  assert {
    condition     = aws_s3_bucket_public_access_block.lab.block_public_policy && aws_s3_bucket_public_access_block.lab.block_public_acls
    error_message = "Bucket phải chặn truy cập công cộng."
  }

  assert {
    condition     = aws_s3_bucket_versioning.lab.versioning_configuration[0].status == "Enabled"
    error_message = "Bucket phải bật versioning."
  }

  assert {
    condition     = aws_instance.lab.metadata_options[0].http_tokens == "required"
    error_message = "EC2 phải yêu cầu IMDSv2."
  }
}
