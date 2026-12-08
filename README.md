# PromptScope Custom Folder

PromptScope adds a **New Custom Folder** command to Windows Explorer. Users choose the folder name, icon text, and color; the tool creates the folder with a matching Windows icon.

## Install for testing

Run `packaging\installer\Install-User.ps1` from PowerShell. This registers the command for the current Windows user only. Restart Windows Explorer if the menu does not appear immediately.

## Use

Right-click an empty area inside a folder or on the desktop, choose **Show more options** if needed, then choose **New Custom Folder**.

## Distribution

The supported public-release path is:

1. Build and test the signed installer.
2. Publish the installer and checksums as a GitHub Release.
3. Replace the placeholders in `packaging\winget\PromptScope.CustomFolder.yaml`.
4. Validate and submit the manifest to `microsoft/winget-pkgs`.

See `docs\RELEASE.md` for the complete release checklist.

## Security

The installer is user-scoped by default. It writes only the Explorer context-menu registration for the current user and does not require administrator rights. Review `SECURITY.md` before publishing.

## License

MIT. See `LICENSE`.
