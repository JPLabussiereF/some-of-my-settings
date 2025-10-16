# Script de Instalacao Automatica
# Execute como Administrador

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Script de Instalacao Automatica" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Funcao para verificar se um comando existe
function Test-CommandExists {
    param($command)
    $exists = $null -ne (Get-Command $command -ErrorAction SilentlyContinue)
    return $exists
}

# Funcao para verificar se um programa esta instalado via winget
function Test-ProgramInstalled {
    param($programId)
    $installed = winget list --id $programId --exact 2>$null
    return $LASTEXITCODE -eq 0
}

# Verifica se winget esta disponivel
if (-not (Test-CommandExists "winget")) {
    Write-Host "[ERRO] Winget nao encontrado. Por favor, atualize o Windows ou instale o App Installer." -ForegroundColor Red
    exit 1
}

Write-Host "[OK] Winget encontrado. Iniciando instalacoes..." -ForegroundColor Green
Write-Host ""

# Lista de programas para instalar
$programs = @(
    @{Name="VS Code"; Id="Microsoft.VisualStudioCode"; Command="code"},
    @{Name="Lightshot"; Id="Skillbrains.Lightshot"; Command=$null},
    @{Name="Postman"; Id="Postman.Postman"; Command="postman"},
    @{Name="Git"; Id="Git.Git"; Command="git"},
    @{Name="Python"; Id="Python.Python.3.12"; Command="python"},
    @{Name="Node.js"; Id="OpenJS.NodeJS.LTS"; Command="node"},
    @{Name="Notepad++"; Id="Notepad++.Notepad++"; Command="notepad++"},
    @{Name="Power BI Desktop"; Id="Microsoft.PowerBI"; Command="PBIDesktop"}
)

# Instala cada programa
foreach ($program in $programs) {
    Write-Host "Verificando $($program.Name)..." -ForegroundColor Yellow
    
    $isInstalled = $false
    
    # Verifica pelo comando (se disponivel)
    if ($program.Command -and (Test-CommandExists $program.Command)) {
        $isInstalled = $true
    }
    # Se nao encontrou pelo comando, verifica pelo winget
    elseif (Test-ProgramInstalled $program.Id) {
        $isInstalled = $true
    }
    
    if ($isInstalled) {
        Write-Host "  [PULAR] $($program.Name) ja esta instalado. Pulando..." -ForegroundColor Gray
    }
    else {
        Write-Host "  [INSTALAR] Instalando $($program.Name)..." -ForegroundColor Cyan
        winget install --id $program.Id --silent --accept-package-agreements --accept-source-agreements
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host "  [OK] $($program.Name) instalado com sucesso!" -ForegroundColor Green
        }
        else {
            Write-Host "  [AVISO] Erro ao instalar $($program.Name)" -ForegroundColor Red
        }
    }
    Write-Host ""
}

# Aguarda um momento para garantir que o VS Code foi instalado
Start-Sleep -Seconds 3

# Importa configuracoes do VS Code
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Importando Configuracoes do VS Code" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$vscodeConfigDir = "$env:APPDATA\Code\User"
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$projectVscodeDir = Join-Path $scriptDir "vscode"

Write-Host "[INFO] Diretorio do script: $scriptDir" -ForegroundColor Cyan
Write-Host "[INFO] Procurando pasta vscode em: $projectVscodeDir" -ForegroundColor Cyan
Write-Host ""

# Verifica se a pasta de configuracoes do projeto existe
if (-not (Test-Path $projectVscodeDir)) {
    Write-Host "[ERRO] Pasta 'vscode' nao encontrada em: $projectVscodeDir" -ForegroundColor Red
    Write-Host "   Certifique-se de que existe uma pasta 'vscode' com os arquivos de configuracao." -ForegroundColor Yellow
    
    # Lista o que existe no diretorio atual para debug
    Write-Host ""
    Write-Host "[DEBUG] Conteudo do diretorio atual:" -ForegroundColor Yellow
    Get-ChildItem $scriptDir | Select-Object Name | Format-Table -AutoSize
}
else {
    # Cria a pasta User se nao existir
    if (-not (Test-Path $vscodeConfigDir)) {
        New-Item -ItemType Directory -Path $vscodeConfigDir -Force | Out-Null
        Write-Host "[OK] Pasta de configuracoes do VS Code criada." -ForegroundColor Green
    }
    
    # Copia settings.json
    $settingsPath = Join-Path $projectVscodeDir "settings.json"
    Write-Host "[INFO] Procurando settings.json em: $settingsPath" -ForegroundColor Cyan
    
    if (Test-Path $settingsPath) {
        Write-Host "[COPIAR] Copiando settings.json..." -ForegroundColor Yellow
        Copy-Item $settingsPath "$vscodeConfigDir\settings.json" -Force
        Write-Host "  [OK] settings.json copiado!" -ForegroundColor Green
    }
    else {
        Write-Host "  [AVISO] settings.json nao encontrado" -ForegroundColor Yellow
    }
    
    # Instala extensoes
    $extensionsPath = Join-Path $projectVscodeDir "extensions.txt"
    Write-Host "[INFO] Procurando extensions.txt em: $extensionsPath" -ForegroundColor Cyan
    
    if (Test-Path $extensionsPath) {
        Write-Host "[INSTALAR] Instalando extensoes do VS Code..." -ForegroundColor Yellow
        
        # Recarrega as variaveis de ambiente para ter acesso ao comando code
        $env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
        
        Get-Content $extensionsPath | ForEach-Object {
            $extension = $_.Trim()
            if ($extension -ne "") {
                Write-Host "  Instalando extensao: $extension" -ForegroundColor Cyan
                code --install-extension $extension --force
            }
        }
        Write-Host "  [OK] Extensoes instaladas!" -ForegroundColor Green
    }
    else {
        Write-Host "  [AVISO] extensions.txt nao encontrado" -ForegroundColor Yellow
    }
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  [CONCLUIDO] Instalacao Concluida!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "[IMPORTANTE] Reinicie o computador para garantir que todas as variaveis de ambiente (PATH) sejam aplicadas corretamente." -ForegroundColor Yellow
Write-Host ""
Write-Host "Pressione qualquer tecla para fechar..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")