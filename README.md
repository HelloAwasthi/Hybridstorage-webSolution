Hybrid Azure Storage & Web Solution: 
Secure Automated BackupsManaging log files and backups is a daily task in DevOps, but doing it securely is where the real challenge lies. This project demonstrates a secure, automated workflow for syncing local VM files to Azure Blob Storage without using a single password or access key.

The Problem 
Most beginners start by hardcoding Storage Account "Access Keys" into their scripts. If that script is accidentally pushed to GitHub, your entire storage account is compromised. I wanted to build a solution that follows the Principle of Least Privilege and uses Identity rather than secrets.

The Solution
I built a Bash-powered automation system that runs on a Linux VM. Instead of keys, the VM uses an Azure Managed Identity.
Managed Identity: I gave the VM its own "ID Card" within Microsoft Entra ID (formerly Azure AD).
RBAC (Role-Based Access Control): I assigned the "Storage Blob Data Contributor" role directly to that VM's identity. This means the VM is the only entity that can talk to the storage container.
Bash Automation: A self-healing script that checks for the existence of logs, handles authentication via the Azure CLI, and uploads files with unique timestamps.

Project Architecture & Logic
The logic follows a simple but robust flow:
Check: Does the log file exist?
Self-Heal: If the file is missing (e.g., first run), the script generates a dummy log to prevent a crash.
Authenticate: Uses az login --identity to request a temporary token from Azure.
Transfer: Streams the file to a specific Blob Container using the Azure CLI.

Troubleshooting: 
The "Real World" MomentDuring the first run, the script failed with ErrorCode:ContainerNotFound.
The Cause: I had a naming mismatch. My script was looking for a container named backups, but I had manually created it as backup in the portal.
The Fix: I updated the CONTAINER variable in the script to match the cloud infrastructure. This was a great reminder that in DevOps, naming consistency across code and infrastructure is vital.

Files in this Repository
backup.sh: The core Bash script containing the logic, error handling, and Azure CLI commands.

How to Use
Deploy a Linux VM and enable System Assigned Managed Identity.Assign the Storage Blob Data Contributor role to the VM on your Storage Account.
Clone this repo onto your VM.
Run chmod +x backup.sh and execute with ./backup.sh.
