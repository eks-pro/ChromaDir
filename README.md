# ChromaDir

ChromaDir adds a **New Custom Folder** command to Windows Explorer. Users choose the folder name, icon text, and color; ChromaDir creates the folder with a matching Windows icon.

## Preview

Here is an example of the colored folders created by ChromaDir:

![ChromaDir folders preview](docs/images/chromadir-preview.png)

## Install for testing

Run `packaging\installer\Install-User.ps1` from PowerShell. This registers the command for the current Windows user only. Restart Windows Explorer if the menu does not appear immediately.

## Use

Right-click an empty area inside a folder or on the desktop, choose **Show more options** if needed, then choose **New Custom Folder**.

ChromaDir marks each generated icon and `desktop.ini` as Hidden, System, and Read-only to reduce accidental deletion. These attributes are not an absolute security boundary; administrators and tools that show protected files can still remove them.

## Distribution

The supported public-release path is:

1. Build and test the signed installer.
2. Publish the installer and checksums as a GitHub Release.
3. Update the manifests in `packaging\winget` with the release URL and checksum.
4. Validate and submit the manifest to `microsoft/winget-pkgs`.

See `docs\RELEASE.md` for the complete release checklist.

## Legal and privacy

Review the [EULA](EULA.md), [disclaimers](DISCLAIMER.md), [privacy notice](PRIVACY.md), [support policy](SUPPORT.md), and [third-party notices](NOTICE.md) before using or distributing ChromaDir.

## Security

The installer is user-scoped by default. It writes only the Explorer context-menu registration for the current user and does not require administrator rights. Review `SECURITY.md` before publishing.

## License

MIT. See `LICENSE`.
