$ErrorActionPreference = 'Stop'
$scriptPath = Join-Path $PSScriptRoot '..\..\src\New-CustomFolder.ps1'
if (-not (Test-Path -LiteralPath $scriptPath)) { throw 'src\New-CustomFolder.ps1 was not found.' }
$command = 'powershell.exe -NoProfile -ExecutionPolicy Bypass -File "' + (Resolve-Path $scriptPath) + '" "%V"'
foreach ($key in @('HKCU\Software\Classes\Directory\Background\shell\ChromaDirCustomFolder','HKCU\Software\Classes\DesktopBackground\Shell\ChromaDirCustomFolder')) {
  reg.exe add $key /ve /d 'New Custom Folder' /f | Out-Null
  reg.exe add $key /v MUIVerb /d 'New Custom Folder' /f | Out-Null
  reg.exe add $key /v Position /d Top /f | Out-Null
  reg.exe add ($key + '\command') /ve /d $command /f | Out-Null
}
foreach ($legacy in @('HKCU\Software\Classes\Directory\Background\shell\PromptScopeCustomFolder','HKCU\Software\Classes\DesktopBackground\Shell\PromptScopeCustomFolder')) { reg.exe delete $legacy /f 2>$null | Out-Null }
Write-Host 'ChromaDir installed for the current user.'
