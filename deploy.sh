#should be used to use all orchestration features

#!/bin/bash
set -euo pipefail

REGION="eu-west-1"

# Check tools
for tool in terraform aws curl; do
    if ! command -v "$tool" >/dev/null; then
        echo "$tool is not installed"
        exit 1
    fi
done

aws sts get-caller-identity

# Terraform
terraform init
terraform validate
terraform plan

read -r -p "Apply changes? (yes/no): " answer

if [ "$answer" != "yes" ]; then
    exit 0
fi

terraform apply

# Get instance ID
INSTANCE_ID=$(terraform state show aws_instance.slice_sip_server |
    awk '$1 == "id" && $2 == "=" {print $3; exit}')

if [ -z "$INSTANCE_ID" ]; then
    echo "Instance ID not found"
    exit 1
fi

echo "Instance: $INSTANCE_ID"

# Wait for SSM
aws ssm wait instance-online \
    --region "$REGION" \
    --instance-ids "$INSTANCE_ID"

# Configure server
bash ansible/runansible.sh "$INSTANCE_ID"

# Check website
PUBLIC_IP=$(terraform output -raw public_ip)

for i in {1..10}; do
    if curl -fsS --max-time 5 "http://$PUBLIC_IP" >/dev/null; then
        echo "Website is running: http://$PUBLIC_IP"
        exit 0
    fi

    sleep 5
done

echo "Website is not responding"
exit 1
