# QuantumShield CLI

**Send an encrypted file without sharing a password.** QuantumShield is a free
command-line tool from [SBS Orbit](https://sbsorbit.com). It lets you encrypt a
file on your own computer using the recipient’s public key. The recipient uses
their private key to recover the file. Neither person needs an account, a cloud
service or a quantum computer.

[Install on Mac](#recommended-for-mac-users) · [All version guides](https://github.com/SBS-Orbit/QuantumShield-Releases/tree/main/learning) · [Beta learning guide](learning/v0.3.0-beta.2.md) · [Download](#download) · [Install](#install) · [Try it](#encrypt-your-first-file) · [How it works](#how-it-works) · [Security limits](#what-you-still-need-to-protect) · [Contact SBS Orbit](#contact-sbs-orbit)

> **Public beta · [v0.3.0-beta.2](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/tag/v0.3.0-beta.2)**
>
> Use synthetic test data only. The encryption format is experimental and has
> not been independently audited. The public download includes the CLI for
> macOS, Windows and Linux. The Go SDK is private.

## What problem does QuantumShield solve?

Imagine you need to send a sample report to a teammate through a shared folder.
Anyone with access to that folder might copy the report. A password-protected
archive gives you another problem to solve. How do you get the password to your
teammate securely?

With QuantumShield, your teammate shares a **public key** once and keeps the
**private key** on their computer. After you verify the public key, you can
encrypt as many reports as you need, even while your teammate is offline.
Each file gets fresh encryption keys. You put only the encrypted `.qenc` file
in the shared folder. Someone who copies it and the public key still lacks
the private key needed to read it.

## Why post-quantum encryption?

A file can stay sensitive for years. An attacker could copy encrypted files
today and keep them until a future quantum computer can break the public-key
methods used to protect them. This risk is called **harvest now, decrypt later**.
It matters even before such a computer exists.

Some widely used public-key methods, including RSA and elliptic-curve key
exchange, are vulnerable in principle to a sufficiently powerful quantum
computer. QuantumShield uses **ML-KEM-768** for the part of the process that
establishes a secret between sender and recipient. It runs on ordinary
computers and is designed to resist attacks from both conventional and
quantum computers. AES-256-GCM then encrypts the file contents.

[NIST’s introduction to post-quantum cryptography](https://www.nist.gov/cybersecurity/what-post-quantum-cryptography)
explains the threat. [NIST FIPS 203](https://csrc.nist.gov/pubs/fips/203/final)
defines ML-KEM. That standard covers one component of QuantumShield. The
product itself has no FIPS certification.

## How it works

Suppose **Maya** wants to send **Sam** a test report.

1. **Sam creates a key pair** with `qtmshd keygen`. Sam sends Maya `public.key`
   and keeps `private.key` secret. Maya confirms the public key with Sam
   through a trusted channel before using it.
2. **Maya encrypts the report** with `qtmshd encrypt`. ML-KEM-768 generates a
   fresh secret and a small block of data that Sam can use to recover it.
   QuantumShield stores that block in `report.qenc` alongside the encrypted
   contents. The secret and the private key stay out of the file.
3. **Maya sends only `report.qenc`** using her usual file-sharing tool.
   QuantumShield works offline and leaves the original report on her computer.
4. **Sam decrypts the file** with `qtmshd decrypt`. Sam’s private key recovers
   the same secret. QuantumShield checks the encrypted contents for changes
   before making the recovered report available at the requested destination.

### What each algorithm does

| Component | Its job |
|---|---|
| ML-KEM-768 | Lets the sender and recipient establish the same secret without sending it directly. |
| HKDF-SHA256 | Derives key material from that secret and the file header, binding it to this file and format. |
| AES-256-GCM | Encrypts the contents and checks for changes using authentication tags. |

### How large a file can I encrypt?

| Original file size | What happens |
|---|---|
| Up to 64 MiB | QuantumShield uses the original v1 format so older clients can read the file. |
| Over 64 MiB through 1 TiB | The same commands automatically use v2 streaming. Both parties need v0.3.0-beta.2 or a compatible build. |

Streaming processes a large file in **1 MiB segments** so it can handle a
backup larger than the computer’s available memory. It checks the segments
in order and detects missing or altered data. Leave enough disk space for
the complete output alongside the original.

## What you still need to protect

- **The recipient’s public key.** If someone substitutes their own public
  key, you could encrypt the file for the wrong person.
- **Your private key and backup.** Losing every copy means losing access.
  Someone who steals the key may be able to decrypt earlier files too.
- **The sender’s identity.** Anyone with the public key can create an
  encrypted file. Confirm who sent it separately. A valid file can also
  be sent again without detection.
- **The original and recovered files.** Both remain readable on disk.
  Use a private folder. Others can still see the encrypted file’s name
  and approximate size.

Read the [security notes](SECURITY.md) before testing. Avoid real payments,
customer records and other confidential data during this preview.

## Download

**New in beta 2** · Use `-i` and `-o` alongside `--input` and `--output`.
Key generation and decryption now accept `--passphrase`. Prefer
`--passphrase-file` to avoid exposing secrets in command history.

[Read the v0.3.0-beta.2 learning guide](https://github.com/SBS-Orbit/QuantumShield-Releases/blob/main/learning/v0.3.0-beta.2.md) for setup, a two-person exercise, recovery and troubleshooting.

### Recommended for Mac users

For this beta, SBS Orbit recommends [Homebrew](https://brew.sh/) on both
Apple silicon and Intel Macs. If you already have Homebrew, open Terminal
and run these commands. You can skip the PKG download and archive extraction.

```sh
brew tap sbs-orbit/quantumshield-releases https://github.com/SBS-Orbit/QuantumShield-Releases.git
brew install sbs-orbit/quantumshield-releases/qtmshd
qtmshd version
```

Homebrew selects the archive for your Mac and checks its SHA-256 digest.
To update an existing Homebrew installation, run `brew update` followed by
`brew upgrade qtmshd`. If a different copy runs, check `type -a qtmshd`.

> **If Apple cannot verify QuantumShield-macOS.pkg**
>
> This beta lacks Apple Developer ID signing and notarization. macOS may
> block the installer. Cancel it and use the Homebrew instructions above
> if permitted by your administrator. Keep Gatekeeper enabled. Homebrew
> and SBS Orbit’s detached signatures do not provide Apple notarization.
> [Apple’s security guidance](https://support.apple.com/en-us/102445)

### Other installation options

Choose one method. Mac users can still download the universal PKG or a
TAR.GZ for their processor. Windows users can choose MSI or ZIP. Linux
users can use the Homebrew commands above or a matching TAR.GZ.
Verify manual downloads before opening or extracting them.

| Computer | Setup wizard | Archive with install script |
|---|---|---|
| Mac · Apple silicon | [Universal PKG](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.2/QuantumShield-macOS.pkg) | [Apple silicon TAR.GZ](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.2/QuantumShield-macOS-AppleSilicon.tar.gz) |
| Mac · Intel | [Universal PKG](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.2/QuantumShield-macOS.pkg) | [Intel TAR.GZ](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.2/QuantumShield-macOS-Intel.tar.gz) |
| Windows · Intel or AMD x64 | [Windows MSI](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.2/QuantumShield-Windows-x64.msi) | [Windows ZIP](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.2/QuantumShield-Windows-x64.zip) |
| Linux · x64 | — | [Linux x64 TAR.GZ](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.2/QuantumShield-Linux-x64.tar.gz) |
| Linux · ARM64 | — | [Linux ARM64 TAR.GZ](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.2/QuantumShield-Linux-ARM64.tar.gz) |

**Unsure which package to choose?** The universal PKG works on both Mac
architectures. On Linux, run `uname -m`. Choose x64 for `x86_64` and ARM64
for `aarch64`.

SBS Orbit provides detached signatures. The Mac installer lacks Apple
notarization and the Windows installer lacks Authenticode signing.
Your operating system may block installation. For help, email [admin@sbsorbit.com](mailto:admin@sbsorbit.com).

## Install

[Verify the download](#verify-the-download) before installation.

### Optional macOS PKG installer

1. Double-click **QuantumShield-macOS.pkg**. Click **Continue**, review the
   terms and choose **Install**. Click **Close** when complete.
2. In Finder press **Shift–Command–H** to open your home folder. Open
   **Applications** and double-click **QuantumShield.command**.
3. Terminal opens with the command list. Try `qtmshd version`.

This installs only for your account. In any other Terminal window you can
run `~/.local/bin/qtmshd version`. The installer leaves shell profiles alone.
If macOS blocks the installer, see [Homebrew for Mac](#recommended-for-mac-users).

### Windows MSI

1. Review the [terms](LICENSE), double-click **QuantumShield-Windows-x64.msi**
   and follow Windows Installer. This build has been checked by extracting
   the payload. Native installation and upgrade testing are pending.
2. Open a new PowerShell window and run `qtmshd version`. The MSI adds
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

## Encrypt your first file

For this test, you play both Maya and Sam. Open a new, empty folder in Terminal or PowerShell. Create a disposable key
pair, encrypt a sample message and recover it with the private key.

```sh
qtmshd keygen --public public.key --private private.key
echo "Hello QuantumShield" > message.txt
qtmshd encrypt -i message.txt -o message.qenc --public-key public.key --no-overwrite
qtmshd decrypt -i message.qenc -o recovered.txt --private-key private.key --no-overwrite
```

Open `recovered.txt` and compare it with `message.txt`. Successful file
commands are silent. Keep `--no-overwrite` to protect existing outputs.

**Keep `private.key` secret.** This example saves it without a passphrase.
See the [quick start](QUICK_START.md) for passphrase protection. When sending
a file to someone else, verify their public key through a trusted channel
before encrypting. Send them the encrypted file and keep your own keys private.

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
| `qtmshd` is missing | For Homebrew check `brew list --versions qtmshd`. For a manual Mac install try `~/.local/bin/qtmshd help`. On Windows, reopen PowerShell. On Linux, check that `~/.local/bin` is on PATH. |
| File exceeds the limit | Run `qtmshd help` to see your build’s limit. Update both computers to v0.3.0-beta.2 for files up to 1 TiB. |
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
