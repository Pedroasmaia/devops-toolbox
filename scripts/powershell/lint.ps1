#requires -Version 5.1
$ErrorActionPreference = "Stop"

if (-not (Get-Module -ListAvailable -Name PSScriptAnalyzer)) {
  Write-Host "Installing PSScriptAnalyzer..."
  Install-Module PSScriptAnalyzer -Scope CurrentUser -Force
}

$files = Get-ChildItem -Path "scripts/powershell" -Recurse -Filter "*.ps1" | Select-Object -Expand FullName
if ($files.Count -gt 0) {
  Invoke-ScriptAnalyzer -Path $files -Severity Warning,Error -Recurse
}
