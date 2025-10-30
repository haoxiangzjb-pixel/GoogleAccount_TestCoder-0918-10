function Get-SystemInfo {
    <#
    .SYNOPSIS
        Obtém informações do sistema e salva em um arquivo com nome aleatório.
    
    .DESCRIPTION
        Esta função coleta várias informações do sistema como nome do computador, 
        sistema operacional, uso de memória, processador e disco rígido, e salva 
        essas informações em um arquivo de texto com um nome aleatório.
    
    .EXAMPLE
        Get-SystemInfo
        Executa a função e salva as informações do sistema em um arquivo com nome aleatório.
    #>
    
    # Coletando informações do sistema
    $systemInfo = @{
        ComputerName = $env:COMPUTERNAME
        UserName = $env:USERNAME
        OperatingSystem = (Get-CimInstance Win32_OperatingSystem).Caption
        OSVersion = (Get-CimInstance Win32_OperatingSystem).Version
        TotalPhysicalMemory = [math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory / 1GB, 2)
        FreePhysicalMemory = [math]::Round([int64](Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory * 1KB / 1GB, 2)
        Processor = (Get-CimInstance Win32_Processor).Name
        TotalVisibleMemorySize = [math]::Round((Get-CimInstance Win32_OperatingSystem).TotalVisibleMemorySize * 1KB / 1GB, 2)
        DiskInfo = Get-CimInstance Win32_LogicalDisk | Where-Object {$_.DriveType -eq 3} | Select-Object DeviceID, VolumeName, 
            @{Name="Size(GB)";Expression={[math]::Round($_.Size / 1GB, 2)}}, 
            @{Name="FreeSpace(GB)";Expression={[math]::Round($_.FreeSpace / 1GB, 2)}}
        DateTime = Get-Date
    }
    
    # Gerando nome aleatório para o arquivo
    $randomName = "SystemInfo_$(Get-Random -Maximum 999999)_$(Get-Date -Format 'yyyyMMdd_HHmmss').txt"
    
    # Formatando as informações
    $output = @"
Sistema de Informações - Relatório
==================================

Data e Hora: $($systemInfo.DateTime)
Nome do Computador: $($systemInfo.ComputerName)
Usuário: $($systemInfo.UserName)
Sistema Operacional: $($systemInfo.OperatingSystem)
Versão do SO: $($systemInfo.OSVersion)
Memória Física Total: $($systemInfo.TotalPhysicalMemory) GB
Memória Física Livre: $($systemInfo.FreePhysicalMemory) GB
Memória Total Visível: $($systemInfo.TotalVisibleMemorySize) GB
Processador: $($systemInfo.Processor)

Informações do Disco:
$($systemInfo.DiskInfo | Format-Table | Out-String)

Relatório gerado em: $(Get-Date)
"@
    
    # Salvando as informações no arquivo
    $output | Out-File -FilePath $randomName -Encoding UTF8
    
    Write-Host "Informações do sistema salvas em: $randomName"
    return $randomName
}

# Chamando a função para testar
Get-SystemInfo