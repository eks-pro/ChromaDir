$ErrorActionPreference = 'Stop'
foreach ($key in @('HKCU\Software\Classes\Directory\Background\shell\PromptScopeCustomFolder','HKCU\Software\Classes\DesktopBackground\Shell\PromptScopeCustomFolder')) { reg.exe delete $key /f | Out-Null }
Write-Host 'PromptScope removed for the current user.'
