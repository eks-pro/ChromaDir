; Compile with Inno Setup after reviewing the publisher identity and install scope.
[Setup]
AppId={{D9F21A9F-7ED5-4CC2-9D6F-8BF0C4E62B1B}
AppName=PromptScope Custom Folder
AppVersion=0.1.0
DefaultDirName={localappdata}\Programs\PromptScope Custom Folder
DefaultGroupName=PromptScope Custom Folder
OutputBaseFilename=PromptScope.CustomFolder.Setup
Compression=lzma
SolidCompression=yes
PrivilegesRequired=lowest
Uninstallable=yes

[Files]
Source: "..\..\src\New-CustomFolder.ps1"; DestDir: "{app}\src"
Source: "Install-User.ps1"; DestDir: "{app}\installer"
Source: "Uninstall-User.ps1"; DestDir: "{app}\installer"

[Run]
Filename: "powershell.exe"; Parameters: "-NoProfile -ExecutionPolicy Bypass -File \"{app}\installer\Install-User.ps1\""; Flags: runhidden waituntilterminated

[UninstallRun]
Filename: "powershell.exe"; Parameters: "-NoProfile -ExecutionPolicy Bypass -File \"{app}\installer\Uninstall-User.ps1\""; Flags: runhidden waituntilterminated
