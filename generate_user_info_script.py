import os
import random
import string

def generate_random_filename(extension=".ps1"):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for _ in range(10))
    return f"{random_name}{extension}"

def create_powershell_user_info_script():
    """Create a PowerShell script to get current user information."""
    powershell_script = """# PowerShell script to get current user information
Write-Host "Current User Information:"
Write-Host "=========================="

# Get current user details
$current_user = $env:USERNAME
$user_domain = $env:USERDOMAIN
$user_full_name = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$current_user'").FullName
$user_sid = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$current_user'").SID

Write-Host "Username: $current_user"
Write-Host "Domain: $user_domain"
if ($user_full_name) {
    Write-Host "Full Name: $user_full_name"
}
Write-Host "SID: $user_sid"

# Get additional user information using whoami command
Write-Host ""
Write-Host "Additional Information from whoami:"
Write-Host "=================================="
whoami /all
"""
    
    # Generate a random filename with .ps1 extension
    random_filename = generate_random_filename(".ps1")
    
    # Write the PowerShell script to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(powershell_script)
    
    print(f"PowerShell script created: {random_filename}")
    return random_filename

if __name__ == "__main__":
    created_file = create_powershell_user_info_script()
    print(f"Successfully created {created_file} with current user information retrieval script.")