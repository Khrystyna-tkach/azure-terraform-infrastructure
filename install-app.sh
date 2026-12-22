#!/bin/bash
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive

# Install system dependencies
apt-get update -yq
apt-get install python3-pip git -yq

# Clone the application repository
REPO_URL="${repository_url}"
WORKDIR="/opt/todoapp"

rm -rf "$WORKDIR"

git clone --depth 1 "$REPO_URL" "$WORKDIR"

# Create a directory for the app and download the files.
mkdir  -p /app
cp -r "$WORKDIR"/app/* /app

pip3 install -r /app/requirements.txt
# Prepare application scripts
sed -i 's/\r$//' /app/start.sh /app/todoapp.service
chmod +x /app/start.sh
# Apply database migrations
cd /app
python3 manage.py migrate --noinput
# Configure and start the systemd service
cp /app/todoapp.service /etc/systemd/system/

systemctl daemon-reload
systemctl start todoapp
systemctl enable todoapp
