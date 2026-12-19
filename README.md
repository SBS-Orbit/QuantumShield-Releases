# QuantumShield CLI

**Send an encrypted file without sharing a password.** QuantumShield is a free
command-line tool from [SBS Orbit](https://sbsorbit.com). It lets you encrypt a
file on your own computer using the recipient’s public key. The recipient uses
their private key to recover the file. Neither person needs an account, a cloud
service or a quantum computer.

[Install on Mac](#recommended-for-mac-users) · [All version guides](https://github.com/SBS-Orbit/QuantumShield-Releases/tree/main/learning) · [Beta learning guide](learning/v0.3.0-beta.3.md) · [Download](#download) · [Install](#install) · [Try it](#encrypt-your-first-file) · [How it works](#how-it-works) · [Security limits](#what-you-still-need-to-protect) · [Contact SBS Orbit](#contact-sbs-orbit)

> **Public beta · [v0.3.0-beta.3](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/tag/v0.3.0-beta.3)**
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
| Over 64 MiB through 1 TiB | The same commands automatically use v2 streaming. Both parties need v0.3.0-beta.3 or a compatible build. |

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

**Beta 3 fixes key generation and command-line validation.** Upgrade before creating new keys. Existing valid beta.2 keys and encrypted files still work. Run `qtmshd version` and confirm `0.3.0-beta.3`.

If key generation failed in an earlier version, do not share any resulting file. A private key could have been saved at the public filename if both paths resolved to one file. If you shared that file, replace the key pair and review any data encrypted for it. See the [release notes](https://github.com/SBS-Orbit/QuantumShield-Releases/blob/v0.3.0-beta.3/CHANGELOG.md) for details.

[Read the v0.3.0-beta.3 learning guide](https://github.com/SBS-Orbit/QuantumShield-Releases/blob/main/learning/v0.3.0-beta.3.md) for setup, a two-person exercise, recovery and troubleshooting.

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
| Mac · Apple silicon | [Universal PKG](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.3/QuantumShield-macOS.pkg) | [Apple silicon TAR.GZ](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.3/QuantumShield-macOS-AppleSilicon.tar.gz) |
| Mac · Intel | [Universal PKG](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.3/QuantumShield-macOS.pkg) | [Intel TAR.GZ](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.3/QuantumShield-macOS-Intel.tar.gz) |
| Windows · Intel or AMD x64 | [Windows MSI](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.3/QuantumShield-Windows-x64.msi) | [Windows ZIP](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.3/QuantumShield-Windows-x64.zip) |
| Linux · x64 | — | [Linux x64 TAR.GZ](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.3/QuantumShield-Linux-x64.tar.gz) |
| Linux · ARM64 | — | [Linux ARM64 TAR.GZ](https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.3/QuantumShield-Linux-ARM64.tar.gz) |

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

**If key generation fails, do not share any file from that attempt.**
Use distinct new paths for the two keys. Confirm that recovery works before
sharing the public key.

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
| File exceeds the limit | Run `qtmshd help` to see your build’s limit. Update both computers to v0.3.0-beta.3 for files up to 1 TiB. |
| Decryption fails | Confirm the private key matches the recipient and the encrypted file was transferred completely. Keep the original file. |

## Performance on Apple M5

Go 1.27.5 on macOS ARM64. The baseline was the pre-optimization code with the benchmark harness added before changing the implementation. The local optimized build caches recipient identifiers, encodes JSON once, avoids intermediate ciphertext copies and overlaps file reads and writes with two 1 MiB buffers for streaming files.

### How we calculated the results

Each table compares the previous implementation with a development build of the optimizations included in beta.3. Testing preceded the final CLI safety changes. These measurements describe one Mac and workload. Use them as a starting point for tests on your own hardware.

- **Sizes** use powers of two. A KiB is 1,024 bytes, a MiB is 1,024 KiB and a GiB is 1,024 MiB. SDK sizes refer to the JSON request body including quotes, before framing and Base64.
- **File time** measures elapsed seconds from launching the CLI until it exits successfully, multiplied by 1,000 for milliseconds. We timed encryption and decryption separately. Input generation and byte comparison were outside both timers.
- **Library and SDK time** uses Go benchmarks with a 400 ms target per run. Go divides timed nanoseconds by completed operations. Divide ns/op by 1,000 for µs or 1,000,000 for ms. A library operation is one encryption or decryption of an in-memory buffer. An SDK operation is a full request and reply.
- **Median** means the middle of three sorted measurements for each build, size and metric. Each Go measurement is a run average. These are neither tail latencies nor guarantees for individual requests.
- **Time or bytes saved** = 100 × (original − optimized) / original. Negative values indicate a regression. We used unrounded values before displaying percentages to one decimal place. For example, the 20 MiB exchange fell from 52,504,490 to 39,541,733 ns/op, saving 24.7%.
- **Allocated bytes per operation (B/op)** = total bytes allocated during the timed loop divided by completed operations. This measures allocation volume. Peak RAM usage was not measured.
- **Throughput** counts only validated exchanges completed by the 60-second deadline. The optimized average was 508,245 / 60 = 8,470.75 exchanges per second. Throughput growth was 100 × (508,245 − 495,319) / 495,319 = 2.6%. We ran this minute test only for 1 KiB requests.

### One minute of SDK traffic

| Build | Completed in 60 seconds | Mean per second |
|---|---:|---:|
| Original | 495,319 | 8,255.3 |
| Optimized | 508,245 | 8,470.8 |

One sequential worker completed **12,926 more exchanges (+2.6%)**. One timed run per build gives limited evidence for a small gain. The worker rotated through 256 independent peer pairs initialized before timing. Each exchange sealed and opened a 1 KiB JSON string and a 10-byte JSON reply, including Base64, replay checks, ID matching and payload checks. No HTTP, network, storage or payment processing was timed.

A separate fresh pair accepted **4,096** exchanges in both builds (500 ms before and 480 ms after), then rejected the next request. Each SDK endpoint tracks up to 4,096 received messages within the five-minute acceptance window. Plan capacity per endpoint. The aggregate figure does not apply to one terminal.

### SDK request and reply

Median of three Go benchmark runs per size. Positive savings mean lower cost. Allocations are cumulative bytes per exchange, excluding setup. These tests use a repeated ASCII character in a JSON string. Structured JSON and escaped content may perform differently.

| Request | Before ms | After ms | Time saved | Before B/op | After B/op | Bytes saved |
|---|---:|---:|---:|---:|---:|---:|
| 1 KiB | 0.120 | 0.116 | +3.4% | 47,163 | 43,451 | +7.9% |
| 10 KiB | 0.143 | 0.139 | +3.2% | 142,180 | 109,317 | +23.1% |
| 100 KiB | 0.377 | 0.326 | +13.4% | 1,075,334 | 751,764 | +30.1% |
| 1 MiB | 2.833 | 2.219 | +21.7% | 12,376,163 | 8,032,878 | +35.1% |
| 5 MiB | 12.349 | 10.282 | +16.7% | 61,028,823 | 38,572,091 | +36.8% |
| 10 MiB | 24.397 | 20.328 | +16.7% | 124,774,924 | 78,470,407 | +37.1% |
| 20 MiB | 52.504 | 39.542 | +24.7% | 249,356,462 | 160,864,329 | +35.5% |

### In-memory library calls

| Payload | Encrypt before µs | After µs | Time saved | Decrypt before µs | After µs | Time saved |
|---|---:|---:|---:|---:|---:|---:|
| 1 KiB | 24.810 | 22.816 | +8.0% | 34.088 | 32.666 | +4.2% |
| 10 KiB | 25.566 | 24.071 | +5.8% | 34.746 | 33.818 | +2.7% |
| 100 KiB | 43.917 | 38.174 | +13.1% | 47.762 | 46.501 | +2.6% |
| 1 MiB | 229.844 | 172.823 | +24.8% | 217.680 | 198.479 | +8.8% |
| 10 MiB | 1,666.941 | 1,336.004 | +19.9% | 1,330.838 | 1,306.657 | +1.8% |
| 20 MiB | 3,351.387 | 2,631.114 | +21.5% | 2,560.951 | 2,557.116 | +0.1% |

### CLI files

Median of three trials per build in milliseconds. The order was original first, optimized first, then original first. Each CLI invocation includes process startup, key loading without a passphrase, local file I/O and output publication. The harness reused random inputs, checked every recovered byte outside the timer and left OS caching enabled. Storage load, caching and process startup can dominate individual results.

| File | Encrypt before ms | After ms | Time saved | Decrypt before ms | After ms | Time saved |
|---|---:|---:|---:|---:|---:|---:|
| 1 MiB | 4.095 | 4.119 | -0.6% | 3.863 | 3.915 | -1.3% |
| 10 MiB | 11.964 | 10.284 | +14.0% | 10.729 | 8.781 | +18.2% |
| 64 MiB | 61.543 | 36.875 | +40.1% | 38.406 | 25.984 | +32.3% |
| 100 MiB | 36.521 | 32.944 | +9.8% | 50.718 | 34.786 | +31.4% |
| 512 MiB | 145.459 | 119.139 | +18.1% | 199.616 | 116.109 | +41.8% |
| 1 GiB | 405.115 | 321.635 | +20.6% | 546.814 | 330.093 | +39.6% |
| 5 GiB | 2,975.047 | 3,089.336 | -3.8% | 2,821.161 | 2,805.279 | +0.6% |
| 10 GiB | 5,943.388 | 5,234.730 | +11.9% | 5,740.716 | 5,363.099 | +6.6% |

All 48 paired round trips matched byte for byte. The 1 MiB cases were slightly slower in both directions and 5 GiB encryption took 3.8% longer. Allocated bytes per SDK exchange fell at every tested size. Three file samples per build are insufficient to establish a reliable speedup for every storage device. Both builds also decrypted each other’s 1 MiB and 100 MiB files successfully.

## Contact SBS Orbit

Email **[admin@sbsorbit.com](mailto:admin@sbsorbit.com)** for installation help, feedback, bug reports,
licensing questions and security concerns. For technical issues, include your
operating system, the output of `qtmshd version` and a reproducible example
using synthetic data.

Report [security concerns privately](SECURITY.md). Never email private keys,
passphrases or confidential files. Ask for a secure channel before sending
sensitive details.

[SBS Orbit](https://sbsorbit.com) · [Release history](CHANGELOG.md) · [Preview terms](LICENSE) · [Go licence](GO-LICENSE)
