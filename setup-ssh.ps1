$sshDir = Join-Path $env:USERPROFILE '.ssh'
$keyFile = Join-Path $sshDir 'id_ed25519'

if (-not (Test-Path $sshDir)) {
    New-Item -ItemType Directory -Path $sshDir -Force | Out-Null
    Write-Host "✓ SSH directory created"
}

if (Test-Path $keyFile) {
    Write-Host "✗ Key already exists at $keyFile"
    exit
}

Write-Host "Generating SSH key (ed25519)..."
& ssh-keygen -t ed25519 -C "marius@github" -f $keyFile -q -N "" 2>&1

if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ SSH key generated successfully!"
    Write-Host ""
    Write-Host "Public key content (copy this to GitHub):"
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    Get-Content "$keyFile.pub"
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    Write-Host ""
    Write-Host "Next steps:"
    Write-Host "1. Go to https://github.com/settings/ssh"
    Write-Host "2. Click 'New SSH key'"
    Write-Host "3. Paste the key above"
    Write-Host "4. Give it a title (e.g., 'Helm Workspace')"
    Write-Host "5. Click 'Add SSH key'"
} else {
    Write-Host "✗ Error generating key"
    exit 1
}
