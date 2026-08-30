# TravelMemory MERN Deployment with Terraform + Ansible

This repository contains the infrastructure-as-code and configuration-management assets required to deploy the TravelMemory MERN application on AWS.

## Project layout

- `terraform/` — AWS VPC, subnets, EC2 instances, security groups, IAM policy, and outputs
- `ansible/` — Node.js, MongoDB, and app deployment playbooks for the EC2 hosts
- `docs/report.md` — detailed implementation and architecture report

## Prerequisites

- AWS account with permission to create VPC, EC2, IAM, and NAT resources
- AWS CLI configured with credentials
- Terraform v1.5+
- Ansible 2.15+
- SSH key pair for EC2 access

## 1) AWS setup

```bash
aws configure
aws sts get-caller-identity
```

Create a key pair:

```bash
aws ec2 create-key-pair --key-name travelmemory-key --query 'KeyMaterial' --output text > travelmemory-key.pem
chmod 400 travelmemory-key.pem
```

## 2) Terraform deployment

```bash
cd terraform
terraform init
terraform plan \
  -var "key_name=travelmemory-key" \
  -var "admin_cidr=$(curl -s https://checkip.amazonaws.com)/32"
terraform apply \
  -var "key_name=travelmemory-key" \
  -var "admin_cidr=$(curl -s https://checkip.amazonaws.com)/32"
```

This creates:

- VPC with public and private subnets
- Internet gateway and NAT gateway
- Security groups for web and database hosts
- Web EC2 instance in public subnet
- Database EC2 instance in private subnet
- IAM role for EC2

The public IP of the web instance is available from Terraform output.

## 3) Ansible deployment

Update the inventory with the Terraform output IPs:

```bash
cd ansible
cp inventory/aws_ec2.yml inventory/aws_ec2.yml.example
```

Then edit `ansible/inventory/aws_ec2.yml`:

```yaml
all:
  hosts:
    web:
      ansible_host: <WEB_PUBLIC_IP>
      ansible_user: ubuntu
      ansible_ssh_private_key_file: ~/.ssh/travelmemory-key.pem
    db:
      ansible_host: <DB_PRIVATE_IP>
      ansible_user: ubuntu
      ansible_ssh_private_key_file: ~/.ssh/travelmemory-key.pem
```

Run the deployment:

```bash
ansible-playbook -i ansible/inventory/aws_ec2.yml ansible/site.yml
```

## 4) Application access

After deployment:

- Frontend: `http://<WEB_PUBLIC_IP>:3000`
- Backend: `http://<WEB_PUBLIC_IP>:3001/hello`
- MongoDB: reachable from the web tier through the private subnet security group

## 5) Notes

The application repository used here is the TravelMemory project from GitHub:

https://github.com/UnpredictablePrashant/TravelMemory

The backend expects:

```env
PORT=3001
MONGO_URI=mongodb://<user>:<password>@<db_private_ip>:27017/travelmemory?authSource=admin
```

The frontend expects:

```env
REACT_APP_BACKEND_URL=http://localhost:3001
```

This project is designed to be used for the assignment submission and can be pushed to a GitHub repository for final delivery.
