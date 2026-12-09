# Lab 03 — Cấp phát hạ tầng AWS với Terraform

Cấu hình tạo EC2, security group, S3 và các cấu hình bảo vệ bucket. Có bảy khai báo resource, gồm một ID ngẫu nhiên để đặt tên bucket. S3 bật versioning, mã hóa SSE-S3 và chặn truy cập công cộng. Security group giới hạn SSH theo địa chỉ máy thực hành.

## Kiểm thử local

Cài Terraform 1.11 trở lên. Những lệnh sau tải provider từ registry, kiểm tra cấu hình và chạy mock providers. Từ khóa `apply` trong bài test chỉ chạy với mock providers.

```powershell
cd terraform-aws-lab
terraform version
terraform fmt -check -recursive
terraform init -backend=false
terraform validate
terraform test
```

## Triển khai trong tài khoản được phê duyệt

Chỉ thực hiện phần này khi đã xác minh quyền, quota và chi phí EC2, EBS, IPv4 công cộng và S3. Kiểm tra region có default VPC. Dùng profile AWS hợp lệ trên máy, tra AMI Amazon Linux 2023 **x86_64** và dùng tên EC2 Key Pair cùng region. Tạo `terraform.tfvars` cục bộ với `ami_id`, `key_name` và `ssh_cidr`. Điều chỉnh `region` và `instance_type` theo tài khoản. File biến, kế hoạch, state và private key nằm ngoài Git.

```powershell
aws sts get-caller-identity
terraform init
terraform plan -out=lab03.tfplan
terraform show lab03.tfplan
terraform apply lab03.tfplan
terraform output
terraform state list
```

Kiểm tra EC2 ở trạng thái running, đối chiếu IP/DNS với output và kiểm tra bucket, versioning, mã hóa trong AWS Console. EC2 mặc định không có web server, do đó HTTP chỉ là rule của security group. Sau khi thu minh chứng, xóa các object và version nếu có ghi dữ liệu thử vào bucket, rồi chạy `terraform destroy` và `terraform state list`. Đối chiếu Console để xác minh tài nguyên đã được thu hồi.

Gói nộp gồm thư mục `terraform-aws-lab/` với ba file Terraform, thư mục ảnh thực tế và file họ tên/MSSV. Ảnh AWS chỉ lấy từ lượt triển khai thực.
