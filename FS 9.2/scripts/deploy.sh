#!/usr/bin/env bash
set -euo pipefail
# Usage: deploy.sh <remote_dir>
REMOTE_DIR="${1:-$REMOTE_APP_DIR}"
echo "Deploying to $REMOTE_DIR"
# Make sure remote dir exists, pull latest image (example with docker)
ssh -o StrictHostKeyChecking=no "$SSH_USER@$SSH_HOST" "mkdir -p $REMOTE_DIR && cd $REMOTE_DIR || exit 1"
# This is a placeholder. In practice you'd `docker pull` the image and restart container,
# or rsync files and restart a service. Example:
ssh "$SSH_USER@$SSH_HOST" "docker pull $DOCKER_IMAGE || true && docker stop myapp || true && docker rm myapp || true || true && docker run -d --name myapp -p 80:3000 $DOCKER_IMAGE"
echo "Deployed."
