# Deployment Report: TravelMemory on AWS using Terraform and Ansible

## Objective

The objective of this assignment is to deploy the TravelMemory MERN application on AWS using Infrastructure as Code (Terraform) and Configuration Management (Ansible). The solution creates a VPC with public and private subnets, launches EC2 instances, configures MongoDB in the private subnet, and deploys the backend and frontend application on the public web instance.

## Architecture

The infrastructure consists of:

- One VPC with a public subnet and a private subnet
- One internet gateway to allow public internet access
- One NAT gateway to allow private subnet outbound traffic
- One web EC2 instance in the public subnet
- One database EC2 instance in the private subnet
- Security groups to isolate services and restrict SSH access to the admin IP

### Component interaction

- The frontend runs on the web EC2 instance, usually on port 3000.
- The backend Node.js API runs on the same web EC2 instance on port 3001.
- The frontend uses the backend at `REACT_APP_BACKEND_URL` to perform API requests.
- MongoDB runs on the private database instance and is exposed only to the web server through the database security group.
- The backend uses the `MONGO_URI` environment variable to connect to MongoDB.

## Terraform implementation

Terraform provisions the AWS resources as follows:

1. Creates a VPC and configures DNS.
2. Creates a public subnet and a private subnet.
3. Adds an Internet Gateway and a NAT Gateway.
4. Defines route tables for the public and private subnets.
5. Launches the web EC2 instance in the public subnet.
6. Launches the database EC2 instance in the private subnet.
7. Creates security groups for SSH and service traffic.
8. Attaches an EC2 IAM role.
9. Outputs the public IP of the web instance.

## Ansible implementation

Ansible handles system configuration and deployment:

1. Installs prerequisite packages.
2. Configures SSH hardening.
3. Installs Node.js and npm on the web node.
4. Installs MongoDB on the database node.
5. Clones the TravelMemory project into `/opt/travelmemory`.
6. Writes the backend `.env` with MongoDB connection details.
7. Installs backend dependencies and starts the Express API.
8. Writes the frontend `.env` with the backend URL.
9. Installs frontend dependencies and builds the production bundle.
10. Runs the frontend static server on port 3000.

## Security hardening

The deployment includes several security controls:

- SSH access restricted to an admin IP CIDR block specified in Terraform variables.
- MongoDB bound to `0.0.0.0` only within the VPC network path, with tight ingress via security group rules.
- Root login disabled on Linux hosts.
- Password authentication disabled for SSH.
- IAM role attached to EC2 instances.

## Application details

The frontend uses the environment variable `REACT_APP_BACKEND_URL`, which is configured to point to the backend server on port 3001. The backend uses `PORT=3001` and `MONGO_URI` to communicate with MongoDB.

## Submission notes

This repository is structured so it can be pushed to GitHub and submitted as the assignment deliverable. The Terraform code creates the infrastructure, while the Ansible playbooks configure and deploy the MERN stack.

## Example commands

### Terraform

```bash
cd terraform
terraform init
terraform plan -var "key_name=travelmemory-key" -var "admin_cidr=$(curl -s https://checkip.amazonaws.com)/32"
terraform apply -var "key_name=travelmemory-key" -var "admin_cidr=$(curl -s https://checkip.amazonaws.com)/32"
```

### Ansible

```bash
cd ansible
ansible-playbook -i inventory/aws_ec2.yml site.yml
```
