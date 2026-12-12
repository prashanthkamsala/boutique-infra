#!/bin/bash
set -euo pipefail

# SonarQube's embedded Elasticsearch refuses to start without these kernel settings.
echo "vm.max_map_count=524288" > /etc/sysctl.d/99-sonarqube.conf
echo "fs.file-max=131072" >> /etc/sysctl.d/99-sonarqube.conf
sysctl --system

apt-get update -y
apt-get install -y docker.io
systemctl enable --now docker

# Startup scripts run on every boot, so only create the container the first time.
if ! docker ps -a --format '{{.Names}}' | grep -q '^sonarqube$'; then
  docker run -d --name sonarqube --restart unless-stopped \
    -p 9000:9000 \
    --ulimit nofile=131072:131072 \
    --ulimit nproc=8192:8192 \
    -v sonarqube_data:/opt/sonarqube/data \
    -v sonarqube_extensions:/opt/sonarqube/extensions \
    -v sonarqube_logs:/opt/sonarqube/logs \
    sonarqube:community
fi
