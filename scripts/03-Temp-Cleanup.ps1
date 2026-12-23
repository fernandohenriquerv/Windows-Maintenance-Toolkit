[CmdletBinding(SupportsShouldProcess=$true)]param([switch]$Apply,[ValidateRange(1,3650)][int]$OlderThanDays=7)
. (Join-Path $PSScriptRoot 'Common.ps1')
if($Apply -and -not(Test-ToolkitAdmin)){throw 'Execute como Administrador para aplicar a limpeza.'}
Start-ToolkitLog -Name 'Limpeza-Temporarios'
try{
 $limite=(Get-Date).AddDays(-$OlderThanDays)
 $pastas=@($env:TEMP,(Join-Path $env:windir 'Temp')) | Select-Object -Unique
 $arquivos=foreach($pasta in $pastas){if(Test-Path $pasta){Get-ChildItem -LiteralPath $pasta -File -Force -Recurse -ErrorAction SilentlyContinue | Where-Object{$_.LastWriteTime -lt $limite}}}
 Write-Host "Arquivos encontrados: $(@($arquivos).Count)"
 if(-not $Apply){Write-Host 'SIMULACAO: nenhum arquivo foi removido. Use -Apply para executar.';$arquivos | Select-Object -First 30 FullName,Length | Format-Table -AutoSize}
 else{foreach($arquivo in $arquivos){try{if($PSCmdlet.ShouldProcess($arquivo.FullName,'Excluir temporario antigo')){Remove-Item -LiteralPath $arquivo.FullName -Force -ErrorAction Stop}}catch{Write-Warning "Arquivo ignorado: $($arquivo.FullName)"}};Write-Host 'Limpeza concluida.'}
}finally{Stop-ToolkitLog}
