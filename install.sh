#!/bin/bash

set -e

echo "Installing nv-dcgm-exporter..."

# 檢查是否有 root 權限
if [ "$EUID" -ne 0 ]; then 
    echo "Please run as root or with sudo"
    exit 1
fi

# 檢查 Docker 和 Docker Compose 是否安裝
if ! command -v docker &> /dev/null; then
    echo "Docker is not installed. Please install Docker first."
    exit 1
fi

if ! command -v docker-compose &> /dev/null && ! docker compose version &> /dev/null; then
    echo "Docker Compose is not installed. Please install Docker Compose first."
    exit 1
fi

# 下載專案到 /opt
cd /opt
if [ -d "nv-dcgm-exporter" ]; then
    echo "Directory /opt/nv-dcgm-exporter already exists. Removing..."
    rm -rf nv-dcgm-exporter
fi

echo "Downloading nv-dcgm-exporter..."
git clone https://github.com/YOUR_USERNAME/nv-dcgm-exporter.git

# 進入目錄並啟動
cd nv-dcgm-exporter
echo "Starting services..."
docker-compose up -d

echo "Installation completed!"
echo "Services are running. Check status with: docker-compose -f /opt/nv-dcgm-exporter/docker-compose.yml ps"