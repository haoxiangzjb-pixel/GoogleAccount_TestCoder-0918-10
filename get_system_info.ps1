function Get-SystemInfo {
    # Obter informações detalhadas do sistema
    $systemInfo = @{
        ComputerName = $env:COMPUTERNAME
        UserName = $env:USERNAME
        OS = (Get-CimInstance Win32_OperatingSystem).Caption
        OSVersion = (Get-CimInstance Win32_OperatingSystem).Version
        Architecture = (Get-CimInstance Win32_OperatingSystem).OSArchitecture
        TotalPhysicalMemory = (Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory
        FreePhysicalMemory = (Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory
        Processor = (Get-CimInstance Win32_Processor).Name
        TotalVisibleMemorySize = (Get-CimInstance Win32_OperatingSystem).TotalVisibleMemorySize
        LastBootUpTime = (Get-CimInstance Win32_OperatingSystem).LastBootUpTime
        LocalTime = (Get-CimInstance Win32_OperatingSystem).LocalDateTime
        DiskInfo = Get-CimInstance Win32_LogicalDisk | Select-Object DeviceID, Size, FreeSpace
        NetworkAdapters = Get-CimInstance Win32_NetworkAdapter | Where-Object {$_.NetEnabled -eq $true} | Select-Object Name, Description, MACAddress
    }

    # Gerar um nome de arquivo aleatório
    $randomFileName = "system_info_" + (Get-Random -Maximum 1000000) + ".txt"
    
    # Converter as informações para string e salvar no arquivo
    $output = "System Information Report`n"
    $output += "=======================`n`n"
    foreach ($key in $systemInfo.Keys) {
        if ($systemInfo[$key] -is [System.Array]) {
            $output += "$key :`n"
            foreach ($item in $systemInfo[$key]) {
                $output += "  - $($item | Out-String)"
            }
        } else {
            $output += "$key : $($systemInfo[$key])`n"
        }
    }
    
    # Salvar as informações no arquivo
    $output | Out-File -FilePath $randomFileName -Encoding UTF8
    
    Write-Output "Informações do sistema salvas no arquivo: $randomFileName"
    return $randomFileName
}

# Chamar a função
Get-SystemInfo