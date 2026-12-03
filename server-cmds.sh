#!/usr/bin/env bash
set -euo pipefail

export IMAGE=$1
docker-compose -f docker-compose.yaml up --detach
echo "success"
