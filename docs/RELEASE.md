# GitHub and WinGet Release Checklist

## Before the first release

1. Use the public GitHub repository `eks-pro/ChromaDir`.
2. Replace the placeholder publisher identity in the WinGet manifests.
3. Review the MIT license copyright holder.
4. Install Inno Setup and compile `packaging\installer\ChromaDir.iss`.
5. Test the installer in a clean Windows VM or Windows Sandbox.
6. Verify install, right-click menu, custom folder creation, icon rendering, and uninstall.
7. Sign the installer with a trusted code-signing certificate.

Generated `.custom-folder.ico` and `desktop.ini` files are marked Hidden, System, and Read-only. Do not use NTFS delete-deny ACLs by default because they interfere with folder moves, cleanup, and uninstall.

## GitHub release

1. Create a tag such as `v0.1.0`.
2. Upload the signed installer and a SHA-256 checksum file.
3. Publish release notes and supported Windows versions.
4. Do not replace release assets after publication.

Generate the checksum with:

```powershell
Get-FileHash .\ChromaDir.Setup.exe -Algorithm SHA256
```

## WinGet submission

1. Update both YAML manifests with the final GitHub URL, version, publisher, and SHA-256.
2. Install or update `wingetcreate`.
3. Validate the manifests:

```powershell
winget validate .\packaging\winget
```

4. Fork `microsoft/winget-pkgs` on GitHub.
5. Place the manifests under the required publisher/package/version directory.
6. Open a pull request to `microsoft/winget-pkgs`.
7. Resolve automated validation feedback and wait for moderator review.

Do not submit placeholders, unsigned test binaries, private URLs, or mutable download links.
