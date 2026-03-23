#Requires -Version 5

# 1
Set-ExecutionPolicy Bypass -Scope Process -Force

# 2
[System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072

# 3
iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))