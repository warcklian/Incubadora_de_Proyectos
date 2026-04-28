# Túnel HTTPS público (Quick Tunnel) hacia Ollama en el host local.
# Requisito: cloudflared instalado y en PATH.
# Uso (desde cualquier directorio):
#   pwsh -File proyectos/ollama_cursor_local/scripts/cloudflared_tunnel.ps1
# O desde esta carpeta del proyecto:
#   pwsh -File scripts/cloudflared_tunnel.ps1

$ErrorActionPreference = "Stop"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$ProjectRoot = Split-Path -Parent $ScriptDir
$EnvFile = Join-Path $ProjectRoot ".env"

$tunnelPort = $null
$hostPort = $null
if (Test-Path $EnvFile) {
    Get-Content $EnvFile | ForEach-Object {
        if ($_ -match '^\s*TUNNEL_LOCAL_PORT\s*=\s*(\d+)\s*$') { $tunnelPort = [int]$Matches[1] }
        if ($_ -match '^\s*OLLAMA_HOST_PORT\s*=\s*(\d+)\s*$') { $hostPort = [int]$Matches[1] }
    }
}
$port = if ($null -ne $tunnelPort) { $tunnelPort } elseif ($null -ne $hostPort) { $hostPort } else { 11434 }

$localUrl = "http://127.0.0.1:$port"
Write-Host "Iniciando Quick Tunnel hacia $localUrl (ajusta OLLAMA_HOST_PORT/TUNNEL_LOCAL_PORT en .env si cambias el puerto)."
Write-Host "Copia la URL https://....trycloudflare.com en el editor: Settings > Models > Base URL .../v1"
& cloudflared tunnel --url $localUrl
