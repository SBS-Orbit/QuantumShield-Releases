# QuantumShield CLI

Encrypt and recover files offline on macOS, Windows or Linux. **Free public
preview for everyone.** No Go installation, account or activation required.
Use synthetic data only. [Preview terms](LICENSE) · [Go licence](GO-LICENSE)

## Download

**Mac users:** [Download the universal Mac installer (.pkg)](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.2.0-alpha.3/QuantumShield-macOS.pkg).
It works on Apple silicon and Intel. Open the file directly without unpacking it.

**Windows users:** [Download the x64 Windows installer (.msi)](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.2.0-alpha.3/QuantumShield-Windows-x64.msi).
Double-click it to install for your account. Both setup wizards have detached signatures.
They lack Apple notarization and Microsoft Authenticode signatures. Your OS may block them.

**Prefer the archive installer?** Choose one of these packages instead.

| Your computer | Download v0.2.0-alpha.3 |
|---|---|
| Windows 64-bit (Intel or AMD) | [Windows ZIP with install.ps1](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.2.0-alpha.3/QuantumShield-Windows-x64.zip) |
| Linux 64-bit (Intel or AMD) | [Download for Linux x64](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.2.0-alpha.3/QuantumShield-Linux-x64.tar.gz) |
| Linux ARM64 | [Download for Linux ARM64](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.2.0-alpha.3/QuantumShield-Linux-ARM64.tar.gz) |

[Apple silicon archive](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.2.0-alpha.3/QuantumShield-macOS-AppleSilicon.tar.gz)
and [Intel archive](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.2.0-alpha.3/QuantumShield-macOS-Intel.tar.gz)
are also available for manual installation. Downloads contain the CLI. The Go SDK is private.

On Linux, run `uname -m`. Choose x64 for `x86_64` and ARM64 for `aarch64`.

## Install

[Verify the download](#verify-the-download) before installation.

### macOS setup wizard

1. Double-click **QuantumShield-macOS.pkg**. Click **Continue**, review the
   terms and choose **Install**. Click **Close** when complete.
2. In Finder press **Shift–Command–H** to open your home folder. Open
   **Applications** and double-click **QuantumShield.command**.
3. Terminal opens with the command list. Try `qtmshd version`.

This installs only for your account. In any other Terminal window you can
run `~/.local/bin/qtmshd version`. The installer leaves shell profiles alone.
If macOS blocks this preview, use the Homebrew option below or contact your
administrator. The detached signature is separate from Apple notarization.

### Windows setup wizard

1. Double-click **QuantumShield-Windows-x64.msi**, review the terms, select
   **Install** and then **Finish**.
2. Open a new PowerShell window and run `qtmshd version`. The wizard adds
   `%LOCALAPPDATA%\Programs\QuantumShield` to your user PATH.
3. To uninstall, open **Settings → Apps → Installed apps → QuantumShield CLI**.

Choose one installation method. The MSI and ZIP install into different user
folders. If you have an older copy, use `Get-Command qtmshd -All` to check paths.

### Archive users only

Extract the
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
