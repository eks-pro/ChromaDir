# Security Policy

## Supported versions

Security fixes are provided for the latest published release.

## Reporting a vulnerability

Do not open a public issue for a suspected security vulnerability. Report it privately to the repository maintainers using GitHub Security Advisories or the private security contact listed in the repository.

Include the affected version, Windows version, reproduction steps, and any relevant logs. Do not include passwords, private keys, or personal data.

## Release security requirements

- Publish SHA-256 checksums for every installer.
- Sign the installer with a certificate trusted by Windows.
- Do not require administrator rights for the user-scoped installer.
- Do not download code or payloads during installation.
- Keep the installer and release assets immutable after publication.
