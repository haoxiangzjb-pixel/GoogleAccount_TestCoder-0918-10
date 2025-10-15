# PowerShell script to get processes and save to a file with random name
$processes = Get-Process
$randomFileName = "processes_" + (Get-Random -Maximum 10000) + ".csv"
$processes | Export-Csv -Path $randomFileName -NoTypeInformation
Write-Host "Processes saved to $randomFileName"