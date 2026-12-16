# QuantumShield CLI releases

## v0.3.0-alpha.1

- Encrypt and decrypt files up to 1 TiB. Files above 64 MiB automatically
  use streaming v2 and require an updated reader. Existing v1 files and keys
  remain compatible.

## v0.2.0-alpha.3

- Windows x64 users can choose a per-user MSI wizard or ZIP with PowerShell installer.
- Install the CLI for your Mac account with one universal Installer package.
- Open QuantumShield.command in your personal Applications folder to start a Terminal session.

## v0.2.0-alpha.2

- Download one package for your platform with an installer and quick start.
- Install through Homebrew on macOS or Linux. Raw CLI binaries remain available.

## v0.2.0-alpha.1

- Opened the preview to everyone for free, without activation or expiry.
- Added optional encrypted key files.
- Added detached release signatures and a signed build record.
- Existing raw keys and v1 envelopes remain readable.

## v0.1.0-alpha.1

First developer preview for authorized evaluation with synthetic data.

- Generate ML-KEM-768 key pairs and encrypt or recover files up to 64 MiB.
- Use `--no-overwrite` to preserve existing outputs.
- Run offline on macOS and Linux (ARM64 and AMD64) or Windows (AMD64).

Download the executable for your system and SHA256SUMS. Follow the installation
instructions in the repository README. Private keys are unencrypted. This
experimental release has no independent audit or production approval.
