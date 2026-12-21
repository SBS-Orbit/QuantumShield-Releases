# QuantumShield CLI releases

## v0.3.0-beta.4

- Rebuilt the CLI from the reorganized Quantum repository. CLI commands and encrypted file formats are unchanged.

## v0.3.0-beta.3

- Fixed a key generation error that could leave a private key at the public filename when both paths referred to the same file. Use distinct new paths.
- The CLI rejects repeated options, including mixed aliases such as `-o` and `--output`. A missing passphrase can no longer silently consume the next option. Use `--option=value` for a value starting with a dash.
- Named pipes are rejected for file, key and passphrase inputs. Unix archives omit the build account’s ownership details.
- Reduced copying and overlapped file reads and writes for streaming encryption and decryption. Existing beta.2 keys and file formats remain compatible. File and message limits remain 1 TiB and 64 MiB respectively.

**Upgrading from an earlier beta**  If key generation failed, do not share any file from that attempt. If you shared a private key or suspect a file was mislabeled, replace that pair, tell your contacts to verify the new public key and review any affected data. Keep the old private key isolated if needed for recovery. Updating the CLI cannot revoke exposed keys.

## v0.3.0-beta.2

- Use `-i` and `-o` for input and output on encrypt and decrypt. Long flags still work.
- Supply a private-key passphrase with `--passphrase` on keygen and decrypt.
  Inline values require 12–1024 bytes without whitespace. Prefer `--passphrase-file`
  because command arguments may appear in shell history and process listings.
- The encryption formats and keys are unchanged from v0.3.0-beta.1.
  File operations support 1 TiB and the private SDK message limit remains 64 MiB.
- The Windows x64 MSI now uses standard Windows Installer dialogs. The ZIP
  with its PowerShell installer remains available.

## v0.3.0-beta.1

- First public beta with a versioned learning guide in every ZIP and TAR.GZ package.
- Website metadata now links to the matching guide. Learn how to exchange files,
  protect keys and verify recovery using the included exercises.
- Existing keys, v1 files and v2 streams remain compatible with v0.3.0-alpha.1.
  The beta keeps the same cryptographic format and experimental status.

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
