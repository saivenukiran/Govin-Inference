# Govin Inference: download, check and install (Windows 11, NVIDIA RTX 50 series).
#
#   powershell -ExecutionPolicy Bypass -File .\install.ps1            # download, check, then start the installer
#   powershell -ExecutionPolicy Bypass -File .\install.ps1 -Silent    # same, but install without pages (needs an administrator shell)
#   powershell -ExecutionPolicy Bypass -File .\install.ps1 -DownloadOnly   # download and check only
#   powershell -ExecutionPolicy Bypass -File .\install.ps1 -Msi       # use the .msi package instead of the setup .exe
#
# What it does: downloads SHA256SUMS and the installer from this repository's release page, checks the file hash against
# SHA256SUMS, checks that the file is signed with the Govin Inference certificate (thumbprint below, see CERTIFICATE.md),
# and only then starts the installer. It stops with an error if any check fails. Read it before you run it.
param(
    [string]$Version = '0.4.1-rc.1',
    [string]$Dir = (Join-Path $env:TEMP 'govin-inference-download'),
    [switch]$Msi,
    [switch]$Silent,
    [switch]$DownloadOnly
)
$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$ExpectedThumbprint = '8BB863AED1836964DDC0DE6DBFB15CA79BBC0203'   # SHA-1 thumbprint published in CERTIFICATE.md
$Base = "https://github.com/saivenukiran/Govin-Inference/releases/download/v$Version"
$Name = "govin-inference-$Version-rtx50-windows-x64" + $(if ($Msi) { '.msi' } else { '-setup.exe' })

New-Item -ItemType Directory -Force -Path $Dir | Out-Null
$sums = Join-Path $Dir 'SHA256SUMS'
$file = Join-Path $Dir $Name
Write-Host "Downloading SHA256SUMS and $Name to $Dir"
Invoke-WebRequest -UseBasicParsing -Uri "$Base/SHA256SUMS" -OutFile $sums
Invoke-WebRequest -UseBasicParsing -Uri "$Base/$Name" -OutFile $file

# 1. hash against SHA256SUMS
$line = Get-Content $sums | Where-Object { $_ -match ('\s' + [regex]::Escape($Name) + '$') } | Select-Object -First 1
if (-not $line) { throw "SHA256SUMS has no line for $Name" }
$expected = ($line -split '\s+')[0].ToLower()
$actual = (Get-FileHash -Algorithm SHA256 -Path $file).Hash.ToLower()
if ($actual -ne $expected) { throw "Hash mismatch for $Name (expected $expected, got $actual). Not installing." }
Write-Host "Hash OK: $actual"

# 2. signature: signed by the published certificate (Windows reports the status as UnknownError because the certificate is self-signed)
$sig = Get-AuthenticodeSignature -FilePath $file
if (-not $sig.SignerCertificate) { throw "$Name is not signed. Not installing." }
if ($sig.SignerCertificate.Thumbprint -ne $ExpectedThumbprint) {
    throw "$Name is signed by another certificate ($($sig.SignerCertificate.Thumbprint)). Not installing."
}
Write-Host "Signature OK: $($sig.SignerCertificate.Subject), thumbprint $ExpectedThumbprint"

if ($DownloadOnly) { Write-Host "Checked file: $file"; return }

# 3. install
Write-Host "Starting the installer (it installs for all users and asks for administrator rights)."
if ($Msi) {
    $a = @('/i', "`"$file`""); if ($Silent) { $a += '/qn' }
    $p = Start-Process -FilePath 'msiexec.exe' -ArgumentList $a -Wait -PassThru
} else {
    $a = @(); if ($Silent) { $a += '/S' }
    if ($a.Count) { $p = Start-Process -FilePath $file -ArgumentList $a -Wait -PassThru } else { $p = Start-Process -FilePath $file -Wait -PassThru }
}
if ($p.ExitCode -ne 0) { throw "The installer ended with exit code $($p.ExitCode)." }
Write-Host "Done. Start 'Govin Inference' from the Start menu."
