#!/usr/bin/env bash
set -euo pipefail

# Create backup directory
mkdir -p backups

# Generate timestamp
stamp=$(date +%F_%H%M%S)

# Create compressed backup
tar -czf "backups/site_${stamp}.tar.gz" site/

# Delete backups older than 14 days
find backups/ -type f -name "*.tar.gz" -mtime +14 -delete

# Record backup details in log file
echo "$(date) - Backup successful: $(du -h "backups/site_${stamp}.tar.gz" | cut -f1)" >> backup.log

echo "Backup completed successfully!"
