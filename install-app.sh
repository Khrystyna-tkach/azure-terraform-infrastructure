#!/bin/bash
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive

# Script to silently install and start the todo web app on the virtual machine. 
# Note that all commands bellow are without sudo - that's because extention mechanism
# runs scripts under root user. 

# install system updates and isntall python3-pip package using apt. '-yq' flags are 
# used to suppress any interactive prompts - we won't be able to confirm operation
# when running the script as VM extention.
apt-get update -yq
apt-get install python3-pip git -yq

REPO_URL="${repository_url}"
WORKDIR="/opt/todoapp"

rm -rf "$WORKDIR"

git clone --depth 1 "$REPO_URL" "$WORKDIR"

# Create a directory for the app and download the files.
mkdir  -p /app
# make sure to uncomment the line bellow and update the link with your GitHub username
# git clone https://github.com/<your-gh-username>/azure_task_12_deploy_app_with_vm_extention.git
cp -r "$WORKDIR"/app/* /app

pip3 install -r /app/requirements.txt

sed -i 's/\r$//' /app/start.sh /app/todoapp.service
chmod +x /app/start.sh

cd /app
python3 manage.py migrate --noinput

cp /app/todoapp.service /etc/systemd/system/

# create a service for the app via systemctl and start the app
systemctl daemon-reload
systemctl start todoapp
systemctl enable todoapp
