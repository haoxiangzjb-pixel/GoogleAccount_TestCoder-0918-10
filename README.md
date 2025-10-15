# PowerShell User Information Script

This repository contains a PowerShell script that retrieves current user information and saves it to a randomly named .ps1 file.

## Script Details

- **File**: `get-user-info.ps1`
- **Function**: Gets current user information and saves it to a randomly named .ps1 file
- **Information collected**:
  - Username
  - Domain
  - Computer Name
  - Home Directory
  - Full Name
  - Description
  - User SID

## How to Run

To run this script, you need a PowerShell environment (Windows or PowerShell installed on Linux/Mac):

1. Open PowerShell
2. Navigate to this directory
3. Execute: `.\get-user-info.ps1`

The script will create a new .ps1 file with a random name containing the user information.