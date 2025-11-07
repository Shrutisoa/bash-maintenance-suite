#!/bin/bash
# Script to update and upgrade system packages (inside container)

echo "$(date): Starting system update..." | tee -a /scripts/maintenance.log
apt update -y && apt upgrade -y
echo "$(date): System update completed." | tee -a /scripts/maintenance.log
