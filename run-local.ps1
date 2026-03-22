param(
    [switch]$SkipInstall,
    [string]$ApiKey
)

$ErrorActionPreference = 'Stop'

function Require-Command {
    param([Parameter(Mandatory = $true)][string]$Name)

    if (-not (Get-Command $Name -ErrorAction SilentlyContinue)) {
        throw "Required command '$Name' was not found. Please install it and try again."
    }
}

Require-Command -Name 'node'
Require-Command -Name 'npm'

if (-not $SkipInstall) {
    Write-Host 'Installing npm dependencies...'
    npm install
}

if ($ApiKey) {
    Write-Host 'Writing GEMINI_API_KEY to .env.local...'
    "GEMINI_API_KEY=$ApiKey" | Set-Content -Path '.env.local' -Encoding UTF8
}

Write-Host 'Starting Vite dev server...'
npm run dev
