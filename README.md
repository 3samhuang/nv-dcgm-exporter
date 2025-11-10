# nv-dcgm-exporter

NVIDIA DCGM Exporter for Prometheus monitoring.

## Quick Install

Run the following command on your target machine:
```bash
curl -fsSL https://raw.githubusercontent.com/3passhuang/nv-dcgm-exporter/main/install.sh | sudo bash
```

### Requirements
- Docker
- Docker Compose
- Root privileges

### Manual Installation

If you prefer to install manually:
```bash
sudo git clone https://github.com/3samhuang/nv-dcgm-exporter.git /opt/nv-dcgm-exporter
cd /opt/nv-dcgm-exporter
sudo docker-compose up -d
```

## Usage

Check service status:
```bash
docker-compose -f /opt/nv-dcgm-exporter/docker-compose.yml ps
```

View logs:
```bash
docker-compose -f /opt/nv-dcgm-exporter/docker-compose.yml logs -f
```

Stop services:
```bash
docker-compose -f /opt/nv-dcgm-exporter/docker-compose.yml down
```