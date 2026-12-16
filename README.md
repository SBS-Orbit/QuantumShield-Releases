# QuantumShield CLI

Encrypt a file with the recipient’s public key. Recover it with the matching
private key. QuantumShield runs offline on macOS, Windows and Linux.
You can use this free preview without an account, activation or Go installation.

[Download](#download) · [Install](#install) · [Try it](#encrypt-your-first-file) · [Verify a download](#verify-the-download) · [Contact SBS Orbit](#contact-sbs-orbit)

> **Public preview · [v0.3.0-alpha.1](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/tag/v0.3.0-alpha.1)**
>
> Use synthetic test data only. Encrypt and recover files up to **1 TiB**.
> For files over 64 MiB, both parties need v0.3.0-alpha.1 or a compatible streaming build. The Go SDK is private.

## Download

Choose **one** package for your computer. For a guided installation on Mac
or Windows, double-click the installer without extracting it. For a script
installation, extract the archive first.

| Computer | Setup wizard | Archive with install script |
|---|---|---|
| Mac · Apple silicon | [Universal PKG](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-alpha.1/QuantumShield-macOS.pkg) | [Apple silicon TAR.GZ](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-alpha.1/QuantumShield-macOS-AppleSilicon.tar.gz) |
| Mac · Intel | [Universal PKG](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-alpha.1/QuantumShield-macOS.pkg) | [Intel TAR.GZ](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-alpha.1/QuantumShield-macOS-Intel.tar.gz) |
| Windows · Intel or AMD x64 | [Windows MSI](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-alpha.1/QuantumShield-Windows-x64.msi) | [Windows ZIP](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-alpha.1/QuantumShield-Windows-x64.zip) |
| Linux · x64 | — | [Linux x64 TAR.GZ](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-alpha.1/QuantumShield-Linux-x64.tar.gz) |
| Linux · ARM64 | — | [Linux ARM64 TAR.GZ](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-alpha.1/QuantumShield-Linux-ARM64.tar.gz) |

**Unsure which package to choose?** The universal PKG works on both Mac
architectures. On Linux, run `uname -m`. Choose x64 for `x86_64` and ARM64
for `aarch64`.

SBS Orbit provides detached signatures. The Mac installer lacks Apple
notarization and the Windows installer lacks Authenticode signing.
Your operating system may block installation. For help, email [admin@sbsorbit.com](mailto:admin@sbsorbit.com).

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

### macOS and Linux archives

Extract the TAR.GZ file and open a terminal in the **QuantumShield** folder.

```sh
sh ./install.sh
export PATH="$HOME/.local/bin:$PATH"
qtmshd version
```

The installer places the app in `~/.local/bin`. Add the export line to your
shell profile if needed in new terminals.

### Windows ZIP

Choose **Extract All**, open the QuantumShield folder and select **Open in
Terminal**. Run these commands in PowerShell.

```powershell
.\install.ps1
qtmshd version
```

This installs to `%LOCALAPPDATA%\QuantumShield` and updates your user PATH.
If local policy blocks scripts, use the verified portable executable with
`.\qtmshd.exe help` or contact your administrator.

### Homebrew on macOS or Linux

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

Open a new, empty folder in Terminal or PowerShell. Create a disposable key
pair, encrypt a sample message and recover it with the private key.

```sh
qtmshd keygen --public public.key --private private.key
echo "Hello QuantumShield" > message.txt
qtmshd encrypt --input message.txt --output message.qenc --public-key public.key --no-overwrite
qtmshd decrypt --input message.qenc --output recovered.txt --private-key private.key --no-overwrite
```

Open `recovered.txt` and compare it with `message.txt`. Successful file
commands are silent. Keep `--no-overwrite` to protect existing outputs.

**Keep `private.key` secret.** This example saves it without a passphrase.
See the [quick start](QUICK_START.md) for passphrase protection. When sending
a file to someone else, verify their public key through a trusted channel
before encrypting. Send them the encrypted file and keep your own keys private.

## How it works

ML-KEM-768 establishes a fresh shared secret for each file. HKDF-SHA256
derives key material, and AES-256-GCM encrypts the contents and detects
tampering. Anyone with the public key can encrypt a file. Successful decryption
does not establish who sent it. Read the [security notes](SECURITY.md)
before testing.

## Verify the download

The archive scripts check the executable against the hash bundled with the package.
This catches corruption. To verify who signed the archive, obtain
`release-public.pem` independently from SBS Orbit via [admin@sbsorbit.com](mailto:admin@sbsorbit.com) and download the matching
`.sig` from [release assets](https://github.com/SBS-Orbit/QuantumShield-Releases/releases).
Run OpenSSL with your archive and signature names before installation. For the Apple silicon archive, run the following command.

```sh
openssl dgst -sha256 -verify release-public.pem -signature QuantumShield-macOS-AppleSilicon.tar.gz.sig QuantumShield-macOS-AppleSilicon.tar.gz
```

Require **Verified OK**. Stop if verification fails. Operating-system publisher
signing is separate. The release also includes raw executables, SHA256SUMS,
provenance.json and detached signatures for advanced users. The automatically
generated source archives contain public documentation and Homebrew metadata.

## Troubleshooting

| Problem | What to check |
|---|---|
| `qtmshd` is missing | On Mac, open the launcher or try `~/.local/bin/qtmshd help`. On Windows, reopen PowerShell. On Linux, check that `~/.local/bin` is on PATH. |
| File exceeds the limit | Run `qtmshd help` to see your build’s limit. Update both computers to v0.3.0-alpha.1 for files up to 1 TiB. |
| Decryption fails | Confirm the private key matches the recipient and the encrypted file was transferred completely. Keep the original file. |

## Contact SBS Orbit

Email **[admin@sbsorbit.com](mailto:admin@sbsorbit.com)** for installation help, feedback, bug reports,
licensing questions and security concerns. For technical issues, include your
operating system, the output of `qtmshd version` and a reproducible example
using synthetic data.

Report [security concerns privately](SECURITY.md). Never email private keys,
passphrases or confidential files. Ask for a secure channel before sending
sensitive details.

[SBS Orbit](https://sbsorbit.com) · [Release history](CHANGELOG.md) · [Preview terms](LICENSE) · [Go licence](GO-LICENSE)
