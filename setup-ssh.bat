@echo off
setlocal enabledelayedexpansion

REM Create SSH directory
if not exist "%USERPROFILE%\.ssh" (
    mkdir "%USERPROFILE%\.ssh"
    echo Created .ssh directory
)

REM Generate SSH key (non-interactive, empty passphrase)
powershell -NoProfile -Command ^
  "$sshDir = Join-Path $env:USERPROFILE '.ssh'; ^
   $keyFile = Join-Path $sshDir 'id_ed25519'; ^
   if (Test-Path $keyFile) { Write-Host 'Key already exists'; exit; } ^
   Write-Host 'Generating SSH key...'; ^
   & ssh-keygen -t ed25519 -C 'marius@github' -f $keyFile -q -N '' 2>&1; ^
   if ($LASTEXITCODE -eq 0) { ^
     Write-Host 'SSH key generated successfully'; ^
     Get-Content ('{0}.pub' -f $keyFile) | Write-Host; ^
   } else { ^
     Write-Host 'Error generating key'; ^
   }"

pause
