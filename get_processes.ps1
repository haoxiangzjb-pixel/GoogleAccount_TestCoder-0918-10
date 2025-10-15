# PowerShell script to get processes and save to a file with a random name

# Generate a random filename
$randomName = [System.IO.Path]::GetRandomFileName()
$fileName = "$randomName.txt"

# Get the list of processes
$processes = Get-Process

# Export the processes to the file
$processes | Out-File -FilePath $fileName

Write-Host "Process list saved to $fileName"