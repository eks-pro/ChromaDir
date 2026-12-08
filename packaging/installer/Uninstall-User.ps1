$ErrorActionPreference = 'Stop'
foreach ($key in @('HKCU\Software\Classes\Directory\Background\shell\ChromaDirCustomFolder','HKCU\Software\Classes\DesktopBackground\Shell\ChromaDirCustomFolder','HKCU\Software\Classes\Directory\Background\shell\PromptScopeCustomFolder','HKCU\Software\Classes\DesktopBackground\Shell\PromptScopeCustomFolder')) { reg.exe delete $key /f 2>$null | Out-Null }
Write-Host 'ChromaDir removed for the current user.'
