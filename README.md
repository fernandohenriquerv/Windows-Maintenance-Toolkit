# Ferramentas de Manutenção do Windows

Conjunto de scripts PowerShell para diagnóstico e manutenção do Windows 10 e 11.

## Recursos
- Diagnóstico de hardware, sistema operacional, BIOS e volumes.
- Verificação e reparo do Windows com DISM e SFC.
- Simulação e limpeza de arquivos temporários antigos.
- Consulta do histórico recente de atualizações.
- Inventário de programas e tarefas de inicialização.
- Registros e relatórios em `C:\TIToolkit\WindowsMaintenance`.

## Requisitos
- Windows 10 ou 11.
- Windows PowerShell 5.1 ou PowerShell 7.
- Permissão de administrador para reparos e algumas operações.

## Instalação e execução
Abra o PowerShell na pasta do projeto e execute:

```powershell
Set-ExecutionPolicy -Scope Process Bypass -Force
.\Executar-Manutencao.ps1
```

A política de execução é alterada apenas na sessão atual.

## Segurança
A limpeza funciona em modo de simulação por padrão. Para excluir arquivos, é necessária a opção `-Apply`. O reparo DISM/SFC exige `-Repair`. O projeto não reinicia o computador automaticamente nem desativa o Defender, Firewall ou UAC.

Faça backup e utilize janela de manutenção antes de executar reparos em equipamentos de produção.
