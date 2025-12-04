<#
Simple helper script to create a virtual environment, install requirements,
load a local `.env` file into the process environment, and run Streamlit.

Usage (PowerShell):
    Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
    .\run_local.ps1

This script is intended to be run from the project root.
#>

param(
    [string]$EnvFile = ".env"
)

# Create virtual environment if missing
if (-not (Test-Path -Path .venv)) {
    Write-Host "Creating virtual environment .venv..."
    python -m venv .venv
}

# Activate the venv for the current script
Write-Host "Activating virtual environment..."
& .\.venv\Scripts\Activate.ps1

Write-Host "Upgrading pip and installing requirements..."
python -m pip install --upgrade pip
pip install -r requirements.txt

# Load .env into process environment variables (simple parser)
if (Test-Path $EnvFile) {
    Write-Host "Loading environment variables from $EnvFile"
    Get-Content $EnvFile | ForEach-Object {
        $line = $_.Trim()
        if ($line -eq "" -or $line.StartsWith("#")) { return }
        $parts = $line -split "=", 2
        if ($parts.Count -eq 2) {
            $name = $parts[0].Trim()
            $value = $parts[1].Trim().Trim('"')
            [System.Environment]::SetEnvironmentVariable($name, $value, "Process")
        }
    }
} else {
    Write-Host "No $EnvFile file found. Create one or set environment variables manually." -ForegroundColor Yellow
}

Write-Host "Starting Streamlit..."
streamlit run resume-analyzer/home.py
