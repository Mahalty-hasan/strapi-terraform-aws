# Strapi Deployment with Terraform on AWS

This project demonstrates how to deploy Strapi headless CMS using Terraform on AWS.

## Steps

1. Create a key pair on AWS and update `variables.tf` with its name.
2. Run `terraform init`.
3. Run `terraform apply`.
4. Access the Strapi instance at the output public IP on port 1337.

## Project Structure

- `main.tf`: EC2 and security group setup
- `variables.tf`: Variables for AWS region, instance type, etc.
- `user_data.sh`: Bootstrap script to install and run Strapi
