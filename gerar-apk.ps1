# Gera o APK assinado com a chave oficial em dist\. Uso no terminal do VS Code: .\gerar-apk.ps1
$ErrorActionPreference = 'Stop'

$env:JAVA_HOME = (Get-ChildItem 'C:\Program Files\Microsoft' -Directory -Filter 'jdk-21*' | Select-Object -First 1).FullName
$env:ANDROID_HOME = "$env:LOCALAPPDATA\Android\Sdk"

if (-not (Test-Path "$PSScriptRoot\keystore.properties")) {
    Write-Host "Falta o keystore.properties com o caminho e a senha da chave."
    exit 1
}

& "$PSScriptRoot\gradlew.bat" -p $PSScriptRoot assembleRelease
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

New-Item -ItemType Directory -Force "$PSScriptRoot\dist" | Out-Null
Copy-Item "$env:LOCALAPPDATA\ClinicaEstetica\build\app\outputs\apk\release\app-release.apk" `
    "$PSScriptRoot\dist\ClinicaEstetica.apk" -Force
Write-Host "APK pronto em dist\ClinicaEstetica.apk"