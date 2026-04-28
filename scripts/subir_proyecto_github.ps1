Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"
$script:DisponibleGH = $false
$PSNativeCommandUseErrorActionPreference = $false

function Test-ComandoDisponible {
    param([Parameter(Mandatory = $true)][string]$Comando)
    return [bool](Get-Command $Comando -ErrorAction SilentlyContinue)
}

function Invoke-Git {
    param([Parameter(Mandatory = $true)][string[]]$Argumentos)
    & git @Argumentos
    if ($LASTEXITCODE -ne 0) {
        throw "Fallo comando git: git $($Argumentos -join ' ')"
    }
}

function Invoke-GH {
    param([Parameter(Mandatory = $true)][string[]]$Argumentos)
    & gh @Argumentos
    if ($LASTEXITCODE -ne 0) {
        throw "Fallo comando gh: gh $($Argumentos -join ' ')"
    }
}

function Get-RutaProyectoPorDefecto {
    if ([string]::IsNullOrWhiteSpace($PSScriptRoot)) {
        return (Get-Location).Path
    }
    return (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..")).Path
}

function Get-OwnerGitHub {
    $ownerDetectado = (& gh api user --jq ".login" 2>$null).Trim()
    if ($LASTEXITCODE -ne 0 -or [string]::IsNullOrWhiteSpace($ownerDetectado)) {
        throw "No se pudo detectar owner de GitHub. Ejecuta: gh auth login"
    }
    return $ownerDetectado
}

function Initialize-Herramientas {
    if (-not (Test-ComandoDisponible -Comando "git")) {
        throw "No se encontro git. Instala Git y vuelve a ejecutar."
    }
    if (-not (Test-ComandoDisponible -Comando "gh")) {
        Write-Host ""
        Write-Host "Aviso: no se encontro gh (GitHub CLI)."
        Write-Host "Instalacion recomendada en Windows:"
        Write-Host " - winget install --id GitHub.cli"
        Write-Host "Luego autentica con:"
        Write-Host " - gh auth login"
        $script:DisponibleGH = $false
        return
    }
    $script:DisponibleGH = $true
    Invoke-GH -Argumentos @("auth", "status")
}

function Test-HayRepoGitLocal {
    param([Parameter(Mandatory = $true)][string]$RutaProyecto)
    return (Test-Path -LiteralPath (Join-Path $RutaProyecto ".git"))
}

function Test-HayRemoteOrigin {
    cmd /c "git remote get-url origin >NUL 2>NUL"
    return ($LASTEXITCODE -eq 0)
}

function Initialize-ReadmeSiNoExiste {
    param([Parameter(Mandatory = $true)][string]$NombreRepo)
    if (-not (Test-Path -LiteralPath "README.md")) {
        $contenido = @(
            "# $NombreRepo"
            ""
            "Repositorio creado y publicado con script de automatizacion."
        ) -join "`n"
        Set-Content -Path "README.md" -Value $contenido -Encoding UTF8
        Write-Host "README.md creado."
    }
}

function Confirm-StagedParaPublicacion {
    Invoke-Git -Argumentos @("add", ".")
    $staged = & git diff --cached --name-only
    $cantidad = 0
    if ($staged) {
        $cantidad = @($staged).Count
    }

    Write-Host ""
    Write-Host "Archivos preparados para publicar: $cantidad"
    if ($staged) {
        @($staged) | Select-Object -First 20 | ForEach-Object { Write-Host " - $_" }
        if (@($staged).Count -gt 20) {
            Write-Host " - ... y $(@($staged).Count - 20) mas"
        }
    }

    $confirmacion = Read-Host "Confirmar publicacion? [S/N]"
    if ($confirmacion -notin @("S", "s")) {
        throw "Operacion cancelada por el usuario."
    }
}

function Initialize-CommitInicialSiHaceFalta {
    param([Parameter(Mandatory = $true)][string]$NombreRepo)

    $hayCommits = $true
    cmd /c "git rev-parse --verify HEAD >NUL 2>NUL"
    if ($LASTEXITCODE -ne 0) {
        $hayCommits = $false
    }

    Initialize-ReadmeSiNoExiste -NombreRepo $NombreRepo

    $archivosNoVersionados = & git ls-files --others --exclude-standard
    $estadoPorcelain = & git status --porcelain
    $sinContenido = -not $archivosNoVersionados -and -not $estadoPorcelain -and -not $hayCommits
    if ($sinContenido) {
        Initialize-ReadmeSiNoExiste -NombreRepo $NombreRepo
    }

    Confirm-StagedParaPublicacion
    $staged = & git diff --cached --name-only
    if ($staged) {
        Invoke-Git -Argumentos @("commit", "-m", "chore: publicar proyecto en GitHub")
        $hayCommits = $true
    }

    if ($hayCommits) {
        Invoke-Git -Argumentos @("branch", "-M", "main")
    }
}

function Invoke-PrimeraPublicacion {
    param([Parameter(Mandatory = $true)][string]$RutaProyecto)
    Push-Location $RutaProyecto
    try {
        if (-not $script:DisponibleGH) {
            throw "La opcion 1 requiere GitHub CLI. Instala gh y ejecuta: gh auth login"
        }

        $nombreRepoDefault = Split-Path -Path $RutaProyecto -Leaf
        $ownerDefault = Get-OwnerGitHub

        Write-Host ""
        Write-Host "=== Primera publicacion en GitHub ==="
        $owner = Read-Host "Owner de GitHub (Enter para '$ownerDefault')"
        if ([string]::IsNullOrWhiteSpace($owner)) {
            $owner = $ownerDefault
        }

        $nombreRepo = Read-Host "Nombre del repositorio (Enter para '$nombreRepoDefault')"
        if ([string]::IsNullOrWhiteSpace($nombreRepo)) {
            $nombreRepo = $nombreRepoDefault
        }

        $visibilidad = Read-Host "Visibilidad [1=private, 2=public, 3=internal] (Enter=1)"
        $visibilidadMap = @{
            "1" = "private"
            "2" = "public"
            "3" = "internal"
        }
        if ([string]::IsNullOrWhiteSpace($visibilidad)) {
            $visibilidadFinal = "private"
        }
        elseif ($visibilidadMap.ContainsKey($visibilidad)) {
            $visibilidadFinal = $visibilidadMap[$visibilidad]
        }
        else {
            throw "Visibilidad invalida. Usa 1, 2 o 3."
        }

        $descripcion = Read-Host "Descripcion (opcional)"

        if (-not (Test-HayRepoGitLocal -RutaProyecto $RutaProyecto)) {
            Write-Host "Inicializando git local..."
            Invoke-Git -Argumentos @("init")
        }

        Initialize-CommitInicialSiHaceFalta -NombreRepo $nombreRepo

        $repoSlug = "$owner/$nombreRepo"
        $remoteEsperado = "https://github.com/$repoSlug.git"

        if (Test-HayRemoteOrigin) {
            Invoke-Git -Argumentos @("remote", "set-url", "origin", $remoteEsperado)
        }
        else {
            cmd /c "gh repo view $repoSlug >NUL 2>NUL"
            $repoRemotoExiste = ($LASTEXITCODE -eq 0)

            if ($repoRemotoExiste) {
                Invoke-Git -Argumentos @("remote", "add", "origin", $remoteEsperado)
            }
            else {
                $createArgs = @("repo", "create", $repoSlug, "--$visibilidadFinal", "--source", ".", "--remote", "origin")
                if (-not [string]::IsNullOrWhiteSpace($descripcion)) {
                    $createArgs += @("--description", $descripcion)
                }
                Invoke-GH -Argumentos $createArgs
            }
        }

        Invoke-Git -Argumentos @("push", "-u", "origin", "main")
        Write-Host ""
        Write-Host "Publicado correctamente en: https://github.com/$repoSlug"
    }
    finally {
        Pop-Location
    }
}

function Invoke-SubidaCambios {
    param([Parameter(Mandatory = $true)][string]$RutaProyecto)
    Push-Location $RutaProyecto
    try {
        if (-not (Test-HayRepoGitLocal -RutaProyecto $RutaProyecto)) {
            throw "Aun no existe .git. Ejecuta primero la opcion 1 (primera publicacion)."
        }
        if (-not (Test-HayRemoteOrigin)) {
            throw "Aun no existe remote origin. Ejecuta primero la opcion 1 (primera publicacion)."
        }

        Invoke-Git -Argumentos @("add", ".")
        $staged = & git diff --cached --name-only
        if (-not $staged) {
            Write-Host "No hay cambios para subir."
            return
        }

        $mensajeDefault = "chore: actualizar proyecto " + (Get-Date -Format "yyyy-MM-dd HH:mm")
        $mensaje = Read-Host "Mensaje commit (Enter para '$mensajeDefault')"
        if ([string]::IsNullOrWhiteSpace($mensaje)) {
            $mensaje = $mensajeDefault
        }

        Invoke-Git -Argumentos @("commit", "-m", $mensaje)
        Invoke-Git -Argumentos @("push", "origin", "main")
        Write-Host "Cambios subidos correctamente."
    }
    finally {
        Pop-Location
    }
}

function Write-Estado {
    param([Parameter(Mandatory = $true)][string]$RutaProyecto)
    Push-Location $RutaProyecto
    try {
        Write-Host ""
        Write-Host "Ruta proyecto: $RutaProyecto"
        if (Test-HayRepoGitLocal -RutaProyecto $RutaProyecto) {
            & git status -sb
            if (Test-HayRemoteOrigin) {
                $remote = (& git remote get-url origin).Trim()
                Write-Host "origin: $remote"
            }
            else {
                Write-Host "origin: no configurado"
            }
        }
        else {
            Write-Host "Estado git: no inicializado"
        }
    }
    finally {
        Pop-Location
    }
}

function Write-Menu {
    Write-Host ""
    Write-Host "=== Menu GitHub - Incubadora ==="
    Write-Host "1) Primera publicacion (crear repo y subir todo)"
    Write-Host "2) Subir todos los cambios"
    Write-Host "3) Ver estado"
    Write-Host "4) Ver ayuda para instalar GitHub CLI (gh)"
    Write-Host "0) Salir"
}

function Write-AyudaGH {
    Write-Host ""
    Write-Host "Instalar GitHub CLI en Windows:"
    Write-Host "1) winget install --id GitHub.cli"
    Write-Host "2) Cerrar y abrir PowerShell"
    Write-Host "3) gh auth login"
    Write-Host "4) Ejecutar de nuevo este script"
}

$rutaProyecto = Get-RutaProyectoPorDefecto
if (-not (Test-Path -LiteralPath $rutaProyecto)) {
    throw "La ruta del proyecto no existe: $rutaProyecto"
}

Initialize-Herramientas

while ($true) {
    Write-Menu
    Write-Host "Proyecto activo: $rutaProyecto"
    $opcion = Read-Host "Selecciona una opcion"
    switch ($opcion) {
        "1" { Invoke-PrimeraPublicacion -RutaProyecto $rutaProyecto }
        "2" { Invoke-SubidaCambios -RutaProyecto $rutaProyecto }
        "3" { Write-Estado -RutaProyecto $rutaProyecto }
        "4" { Write-AyudaGH }
        "0" { break }
        default { Write-Host "Opcion invalida. Usa 0, 1, 2, 3 o 4." }
    }
}
