#Requires -Version 5

Write-Host -NoNewLine "`n>>1. Initialize configurations "

Write-Host -NoNewLine "`n`t choco allow global confirmation .."
choco feature enable -n allowGlobalConfirmation

Write-Host -NoNewLine "`n`t make refresh env available .."
$env:ChocolateyInstall=Convert-Path "$((Get-Command choco).Path)\..\.."
Import-Module "$env:ChocolateyInstall\helpers\chocolateyProfile.psm1"
refreshenv

Write-Host -NoNewLine "`n>>2. Install programs"
Write-Host -NoNewLine "`n`t cmder .."
choco install cmder
Write-Host -NoNewLine "`n`t postman .."
choco install postman
Write-Host -NoNewLine "`n`t path-copy-copy .."
choco install path-copy-copy

Write-Host -NoNewLine "`n`t powershell-core .."
choco install powershell-core
Write-Host -NoNewLine "`n`t dotnetcore-sdk .."
choco install dotnetcore-sdk 

Write-Host -NoNewLine "`n`t awscli .."
choco install awscli

# Write-Host -NoNewLine "`n>>3. "

refreshenv

# End
Write-Host -NoNewLine "`nEnd. "