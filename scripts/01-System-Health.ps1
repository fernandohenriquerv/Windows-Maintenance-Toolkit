. (Join-Path $PSScriptRoot 'Common.ps1')
Start-ToolkitLog -Name 'Diagnostico'
try{
 $pc=Get-CimInstance Win32_ComputerSystem
 $os=Get-CimInstance Win32_OperatingSystem
 $cpu=Get-CimInstance Win32_Processor
 $discos=Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' | Select-Object DeviceID,FileSystem,@{n='TamanhoGB';e={[math]::Round($_.Size/1GB,2)}},@{n='LivreGB';e={[math]::Round($_.FreeSpace/1GB,2)}}
 Write-Host '=== COMPUTADOR ===';$pc | Select-Object Manufacturer,Model,@{n='MemoriaGB';e={[math]::Round($_.TotalPhysicalMemory/1GB,2)}} | Format-List
 Write-Host '=== WINDOWS ===';$os | Select-Object Caption,Version,BuildNumber,LastBootUpTime | Format-List
 Write-Host '=== PROCESSADOR ===';$cpu | Select-Object Name,NumberOfCores,NumberOfLogicalProcessors | Format-Table -AutoSize
 Write-Host '=== DISCOS ===';$discos | Format-Table -AutoSize
 $dados=[ordered]@{Computador=$pc;Windows=$os;Processador=$cpu;Volumes=$discos}
 $saida=Join-Path $script:ReportDir ("Diagnostico-$env:COMPUTERNAME-$(Get-Date -Format yyyyMMdd-HHmmss).json")
 $dados | ConvertTo-Json -Depth 4 | Set-Content -Encoding UTF8 $saida
 Write-Host "Relatorio salvo: $saida"
}finally{Stop-ToolkitLog}
