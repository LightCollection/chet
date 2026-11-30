# BC_TEAM4

This project demonstrates an automated CI/CD pipeline developed as part of a group project during the Accenture DevOps Bootcamp. The architecture uses GitHub as a source code repository, with GitHub Actions configured to trigger automated Docker image builds and smoke tests upon code changes, with optional publishing to Docker Hub. Jenkins manages the build and deployment process, deploying the containerized application to AWS EC2 via AWS Systems Manager (SSM). Terraform is used for infrastructure provisioning, while Ansible handles server configuration and dependency installation.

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

## Running the project

### Local demo

```bash
docker build -t slice-sip .
docker run --rm -p 8080:80 slice-sip
```

Open http://localhost:8080.

### CI and optional publishing

GitHub Actions builds the image and checks the HTTP response without credentials. To publish to your own Docker Hub namespace, configure repository secrets `DOCKER_USERNAME` and `DOCKER_PASSWORD` (an access token).

### AWS deployment

Requires Terraform, AWS CLI, curl, AWS credentials with EC2, IAM and SSM permissions, and a default VPC with internet access in eu-west-1.

Run `bash deploy.sh` to provision EC2, configure it using Ansible through SSM, build the application on the instance and verify HTTP availability. Review the Terraform plan before approving. AWS resources may incur charges; run `terraform destroy` when finished.

Alternatively, configure Jenkins with a Docker Hub credential named `dockerhub-creds`, AWS access and Docker. Supply your own public Docker Hub repository as `DOCKERHUB_REPO` and the Terraform `instance_id` output as `EC2_INSTANCE_ID`. Jenkins publishes a versioned image and deploys it via SSM.

This is a portfolio adaptation of the original team project. The cloud deployment requires a configured AWS account; CI does not provision cloud resources.
