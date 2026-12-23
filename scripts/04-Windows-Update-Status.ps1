. (Join-Path $PSScriptRoot 'Common.ps1')
Start-ToolkitLog -Name 'Estado-Atualizacoes'
try{
 Write-Host '=== SERVICOS ===';Get-Service wuauserv,bits -ErrorAction SilentlyContinue | Format-Table Name,Status,StartType
 Write-Host '=== ATUALIZACOES RECENTES (45 DIAS) ==='
 Get-HotFix -ErrorAction SilentlyContinue | Where-Object{$_.InstalledOn -and $_.InstalledOn -ge (Get-Date).AddDays(-45)} | Sort-Object InstalledOn -Descending | Format-Table HotFixID,Description,InstalledOn -AutoSize
 Write-Host 'Esta consulta nao instala atualizacoes.'
}finally{Stop-ToolkitLog}
