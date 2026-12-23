[CmdletBinding()]param([switch]$Repair)
. (Join-Path $PSScriptRoot 'Common.ps1')
if(-not(Test-ToolkitAdmin)){throw 'Execute como Administrador.'}
Start-ToolkitLog -Name 'Reparo-Windows'
try{
 Write-Host 'Verificando a imagem do Windows...'
 & DISM.exe /Online /Cleanup-Image /CheckHealth
 if($Repair){
  Write-Warning 'O reparo pode demorar.'
  & DISM.exe /Online /Cleanup-Image /RestoreHealth
  & sfc.exe /scannow
 }else{Write-Host 'Somente verificacao. Use -Repair para reparar a imagem e os arquivos do sistema.'}
}finally{Stop-ToolkitLog}
