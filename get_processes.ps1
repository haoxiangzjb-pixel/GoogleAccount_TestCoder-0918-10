$processList = Get-Process
$randomFileName = "ProcessList_" + (Get-Random) + ".csv"
$processList | Export-Csv -Path $randomFileName -NoTypeInformation
Write-Output "Process list exported to $randomFileName"