$ErrorActionPreference = 'Stop'
$scriptDir = Join-Path $PSScriptRoot 'scripts'
while ($true) {
    Clear-Host
    Write-Host '========================================'
    Write-Host '       FERRAMENTAS DE MANUTENCAO'
    Write-Host '========================================'
    Write-Host '1 - Diagnostico geral do sistema'
    Write-Host '2 - Verificar DISM e SFC'
    Write-Host '3 - Reparar Windows (DISM + SFC)'
    Write-Host '4 - Simular limpeza de temporarios'
    Write-Host '5 - Aplicar limpeza de temporarios'
    Write-Host '6 - Consultar atualizacoes recentes'
    Write-Host '7 - Inventario de inicializacao'
    Write-Host '0 - Sair'
    $choice = Read-Host 'Escolha'
    switch ($choice) {
        '1' { & (Join-Path $scriptDir '01-System-Health.ps1') }
        '2' { & (Join-Path $scriptDir '02-DISM-SFC.ps1') }
        '3' {
            if ((Read-Host 'Digite REPARAR para confirmar') -ceq 'REPARAR') {
                & (Join-Path $scriptDir '02-DISM-SFC.ps1') -Repair
            }
        }
        '4' { & (Join-Path $scriptDir '03-Temp-Cleanup.ps1') }
        '5' {
            $days = Read-Host 'Arquivos com mais de quantos dias? (7)'
            if ([string]::IsNullOrWhiteSpace($days)) { $days = 7 }
            & (Join-Path $scriptDir '03-Temp-Cleanup.ps1') -Apply -OlderThanDays ([int]$days)
        }
        '6' { & (Join-Path $scriptDir '04-Windows-Update-Status.ps1') }
        '7' { & (Join-Path $scriptDir '05-Startup-Inventory.ps1') }
        '0' { break }
        default { Write-Host 'Opcao invalida.' }
    }
    if ($choice -eq '0') { break }
    Read-Host 'Pressione Enter para continuar'
}
