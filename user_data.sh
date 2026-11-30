#!/bin/bash
set -eu
export DEBIAN_FRONTEND=noninteractive
apt-get update -y
apt-get install -y docker.io
systemctl enable --now docker
snap install amazon-ssm-agent --classic || snap list amazon-ssm-agent
snap start amazon-ssm-agent
