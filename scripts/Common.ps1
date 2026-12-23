$script:ToolkitRoot='C:\TIToolkit\WindowsMaintenance'
$script:LogDir=Join-Path $script:ToolkitRoot 'Logs'
$script:ReportDir=Join-Path $script:ToolkitRoot 'Reports'
New-Item -ItemType Directory -Force -Path $script:LogDir,$script:ReportDir | Out-Null
function Start-ToolkitLog { param([string]$Name) $stamp=Get-Date -Format 'yyyyMMdd-HHmmss'; $script:CurrentLog=Join-Path $script:LogDir "$Name-$env:COMPUTERNAME-$stamp.log"; Start-Transcript -Path $script:CurrentLog -Append | Out-Null }
function Stop-ToolkitLog { try{Stop-Transcript | Out-Null}catch{} }
function Test-ToolkitAdmin { $id=[Security.Principal.WindowsIdentity]::GetCurrent();$p=[Security.Principal.WindowsPrincipal]::new($id);return $p.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator) }
