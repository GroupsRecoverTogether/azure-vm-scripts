# Install Azure Data Studio via Chocolatey
$ErrorActionPreference = "Stop"

function Write-Log {
    param($Message)
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    Write-Output "$timestamp - $Message"
}

Write-Log "Installing Azure Data Studio via Chocolatey..."

try {
    # Install Chocolatey if not present
    if (-not (Get-Command choco -ErrorAction SilentlyContinue)) {
        Write-Log "Installing Chocolatey..."
        Set-ExecutionPolicy Bypass -Scope Process -Force
        [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072
        Invoke-Expression ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
        
        # Refresh environment variables
        $env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
    }
    
    Write-Log "Installing Azure Data Studio using Chocolatey..."
    & choco install azure-data-studio -y --no-progress
    
    if ($LASTEXITCODE -eq 0) {
        Write-Log "Azure Data Studio installed successfully via Chocolatey!"
    } else {
        throw "Chocolatey installation failed with exit code: $LASTEXITCODE"
    }
    
} catch {
    Write-Log "Error: $($_.Exception.Message)"
    exit 1
}