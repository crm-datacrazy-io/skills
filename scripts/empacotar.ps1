# Gera dist/<skill>.zip para cada pasta em skills/ (para enviar no Claude.ai ou anexar ao Release).
# Uso: powershell -File scripts/empacotar.ps1
$root = Split-Path -Parent $PSScriptRoot
$dist = Join-Path $root 'dist'
New-Item -ItemType Directory -Force $dist | Out-Null

Get-ChildItem (Join-Path $root 'skills') -Directory | ForEach-Object {
    if (-not (Test-Path (Join-Path $_.FullName 'SKILL.md'))) {
        Write-Warning "$($_.Name): sem SKILL.md, ignorada"
        return
    }
    $zip = Join-Path $dist "$($_.Name).zip"
    Remove-Item $zip -ErrorAction SilentlyContinue
    Compress-Archive -Path $_.FullName -DestinationPath $zip
    Write-Output "ok  $zip"
}
