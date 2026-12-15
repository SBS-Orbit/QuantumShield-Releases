# QuantumShield CLI

Encrypt and recover files offline on macOS, Windows or Linux. **Free public
preview for everyone.** No Go installation, account or activation required.
Use synthetic data only. [Preview terms](LICENSE) · [Go licence](GO-LICENSE)

## Download

**Choose one package.** Each includes the command-line app, a local installer
and a quick start. The Go SDK is separate and private.

| Your computer | Download v0.2.0-alpha.2 |
|---|---|
| Mac with Apple silicon (M series) | [Download for Apple silicon](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.2.0-alpha.2/QuantumShield-macOS-AppleSilicon.tar.gz) |
| Mac with Intel processor | [Download for Intel Mac](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.2.0-alpha.2/QuantumShield-macOS-Intel.tar.gz) |
| Windows 64-bit (Intel or AMD) | [Download for Windows](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.2.0-alpha.2/QuantumShield-Windows-x64.zip) |
| Linux 64-bit (Intel or AMD) | [Download for Linux x64](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.2.0-alpha.2/QuantumShield-Linux-x64.tar.gz) |
| Linux ARM64 | [Download for Linux ARM64](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.2.0-alpha.2/QuantumShield-Linux-ARM64.tar.gz) |

On a Mac, open **Apple menu → About This Mac** and check Chip or Processor.
On Linux, run `uname -m`. Choose x64 for `x86_64` and ARM64 for `aarch64`.

## Install

[Verify the archive](#verify-the-download) before installation. Extract the
entire archive and open a terminal in the extracted **QuantumShield** folder.

### macOS and Linux

```sh
sh ./install.sh
export PATH="$HOME/.local/bin:$PATH"
qtmshd version
```

The installer places the app in `~/.local/bin`. Add the export line to your
shell profile if needed in new terminals.

### Windows

Choose **Extract All**, open the QuantumShield folder and select **Open in
Terminal**. In PowerShell run:

```powershell
.\install.ps1
qtmshd version
```

This installs to `%LOCALAPPDATA%\QuantumShield` and updates your user PATH.
If local policy blocks scripts, use the verified portable executable with
`.\qtmshd.exe help` or contact your administrator.

### Prefer Homebrew?

Skip manual installation. The tap uses the same public distribution repository.
Homebrew selects the archive and verifies its SHA-256 digest.

```sh
brew tap sbs-orbit/quantumshield-releases https://github.com/SBS-Orbit/QuantumShield-Releases.git
brew install sbs-orbit/quantumshield-releases/qtmshd
qtmshd version
```

To update, run `brew update` followed by `brew upgrade qtmshd`. Manual users
can rerun the installer from a newer package. Back up your keys separately.

## Encrypt your first file

[Follow the quick start](QUICK_START.md) for a complete round trip using
disposable keys. The CLI handles files up to 64 MiB. Use `--no-overwrite`
to keep existing outputs. Run `qtmshd help` for the command list.

## Verify the download

The installers check the executable against the hash bundled with the package.
This catches corruption. To verify who signed the archive, obtain
`release-public.pem` independently from SBS Orbit and download the matching
`.sig` from [release assets](https://github.com/SBS-Orbit/QuantumShield-Releases/releases).
Run OpenSSL with your archive and signature names before extracting. For example:

```sh
openssl dgst -sha256 -verify release-public.pem -signature QuantumShield-macOS-AppleSilicon.tar.gz.sig QuantumShield-macOS-AppleSilicon.tar.gz
```

Require **Verified OK**. Stop if verification fails. Operating-system publisher
signing is separate. The release also includes raw executables, SHA256SUMS,
provenance.json and detached signatures for advanced users. The automatically
generated source archives contain public documentation and Homebrew metadata.

## Feedback

[Report an issue](https://github.com/SBS-Orbit/QuantumShield-Releases/issues)
with your OS, version and a synthetic example. [Report security concerns
privately](SECURITY.md). Never share your private key or passphrase.

[Release history](CHANGELOG.md) · [SBS Orbit](https://sbsorbit.com)
