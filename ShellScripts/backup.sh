
#!/bin/bash

# Backup Script

# Check whether an argument is provided
if [ $# -eq 0 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE="$1"

# Check whether the source folder exists
if [ ! -d "$SOURCE" ]; then
    echo "Error: Folder '$SOURCE' does not exist."
    exit 1
fi

# Create backup directory
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

# Generate timestamp
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

# Create archive filename
BACKUP_FILE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"

# Create compressed backup
if tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"; then

    # Get backup file size
    SIZE=$(du -h "$BACKUP_FILE" | awk '{print $1}')

    # Print success message
    echo "Backup created successfully!"
    echo "Backup file: $BACKUP_FILE"
    echo "Backup size: $SIZE"

    # Append success entry to log
    echo "$TIMESTAMP - SUCCESS - $BACKUP_FILE - Size: $SIZE" >> "$BACKUP_DIR/backup.log"

else
    echo "Error: Backup creation failed."

    # Append failure entry to log
    echo "$TIMESTAMP - FAILED - $SOURCE" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
