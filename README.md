# BC_TEAM4

This project demonstrates an automated CI/CD pipeline developed as part of a group draft-project during the Accenture DevOps Bootcamp. The architecture uses GitHub as a source code repository, with GitHub Actions configured to trigger automated Docker image builds and publish them to Docker Hub upon code changes. Jenkins manages the build and deployment process, deploying the containerized application to AWS EC2 via AWS Systems Manager (SSM). Terraform is used for infrastructure provisioning, while Ansible handles server configuration and dependency installation.

## Tech Stack

- Git & GitHub
- GitHub Actions
- Jenkins
- Docker & Docker Hub
- Terraform (Infrastructure as Code)
- Ansible (Configuration Management)
- AWS EC2 & Systems Manager (SSM)
- AWS IAM & VPC
- Linux (Ubuntu)
- Bash

## Key Features

- Automated CI/CD pipeline
- Docker image building, versioning, and publishing
- Infrastructure provisioning with Terraform
- Automated server configuration with Ansible
- Remote application deployment via AWS SSM
- Deployment orchestration using Bash
- Application availability checks
- Credential management
- SSH-free remote server management
