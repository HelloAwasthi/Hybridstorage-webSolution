#!/bin/bash

# ==========================================
# 1. CONFIGURATION (Edit these)
# ==========================================
STORAGE_ACCOUNT="mystoragelogsakshat"  # Replace with your storage account name
CONTAINER="backups"                  # Replace with your container name
LOG_FILE="./demo_app.log"            # Using a local file for easier testing
BACKUP_NAME="backup-$(date +%Y-%m-%d-%H%M).log"

echo "---------------------------------------"
echo "Starting Azure Hybrid Storage Solution"
echo "Date: $(date)"
echo "---------------------------------------"

# ==========================================
# 2. THE LOGIC (If/Else)
# ==========================================

if [ -f "$LOG_FILE" ]; then
    echo "[SUCCESS] Found $LOG_FILE. Proceeding with upload..."

    # Login using Managed Identity
    echo "Logging into Azure via Managed Identity..."
    az login --identity --allow-no-subscriptions # Added flag for faster login

    # Upload to Azure Blob Storage
    echo "Uploading file as: $BACKUP_NAME"
    az storage blob upload \
        --account-name "$STORAGE_ACCOUNT" \
        --container-name "$CONTAINER" \
        --name "$BACKUP_NAME" \
        --file "$LOG_FILE" \
        --auth-mode login

    if [ $? -eq 0 ]; then
        echo "---------------------------------------"
        echo "RESULT: Upload Successful! Check your Azure Portal."
    else
        echo "RESULT: Upload failed. Check permissions (RBAC)."
    fi

else
    echo "[NOTICE] Log file not found at $LOG_FILE."
    echo "Creating a dummy log file for you now..."
    
    # This creates the file so it exists for the next run
    echo "Log entry created on $(date) by the automation script." > "$LOG_FILE"
    
    echo "---------------------------------------"
    echo "RESULT: Test file created! RUN THIS SCRIPT AGAIN to upload it."
fi
echo "---------------------------------------"
