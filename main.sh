#!/bin/bash
# Run all maintenance tasks sequentially

echo "Starting full maintenance suite..." | tee -a /scripts/maintenance.log
./backup.sh
./update.sh
./monitor.sh
echo "$(date): All maintenance tasks completed." | tee -a /scripts/maintenance.log
