# FJWU Tech Fest — Automated AWS Deployment (Lab 15)

Automated Infrastructure as Code (Terraform) and web server configuration for the FJWU Tech Fest website in `ap-south-1`.

## Architecture & Decisions
- **Network Design:** VPC `10.20.0.0/16` with two public subnets across different Availability Zones, an Internet Gateway, and a public route table.
- **Compute & Load Balancing:** Ubuntu EC2 instances (`t3.micro` / free-tier eligible) behind an Application Load Balancer (ALB) for round-robin traffic across instances.
- **Web Server & Content Delivery:** Nginx serving the Tech Fest landing page with each instance's hostname and IP injected.
- **Security & Cost Control:** SSH (port 22) restricted to `/32` IP, private key (`techfest-key.pem`) stored outside the repo, remote Terraform state in S3 (`fjwu-techfest-tfstate-eman-mum`), resource tags, and `terraform destroy` after use.
- **Extra Feature / Workaround:** Manual SSH/SCP configuration with `ansible/files/index.html` due to Git Bash/Ansible environment constraints; ready for a `terraform validate` GitHub Actions workflow.

## Quick Commands
- `cd terraform`
- `terraform init`
- `terraform validate`
- `terraform apply -var="key_name=techfest-key" -var="my_ip_cidr=111.68.96.22/32"`
- `terraform plan -var="key_name=techfest-key" -var="my_ip_cidr=111.68.96.22/32"`
- `terraform destroy -var="key_name=techfest-key" -var="my_ip_cidr=111.68.96.22/32"`
