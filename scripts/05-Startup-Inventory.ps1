. (Join-Path $PSScriptRoot 'Common.ps1')
Start-ToolkitLog -Name 'Inventario-Inicializacao'
try{
 $itens=Get-CimInstance Win32_StartupCommand -ErrorAction SilentlyContinue | Select-Object Name,Command,Location,User
 $tarefas=Get-ScheduledTask -ErrorAction SilentlyContinue | Select-Object TaskPath,TaskName,State
 $stamp=Get-Date -Format yyyyMMdd-HHmmss
 $itens | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $script:ReportDir "Inicializacao-$stamp.csv")
 $tarefas | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $script:ReportDir "Tarefas-$stamp.csv")
 Write-Host "Itens de inicializacao: $(@($itens).Count)"
 Write-Host "Tarefas agendadas: $(@($tarefas).Count)"
}finally{Stop-ToolkitLog}
