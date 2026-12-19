# Your first encrypted file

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

After installing through Homebrew, skip to [the test](#try-it-with-test-data).

### Manual packages

Verify the downloaded package and signature before installing. For the
optional universal Mac PKG, follow the installer if macOS allows it.
Open Finder → Go → Home → Applications → QuantumShield.command,
then skip to the test below.

If you downloaded the Windows MSI, double-click it and select Install. Open a
new PowerShell window when it finishes. Run `qtmshd version` and skip to the test.

For ZIP or tar.gz downloads, extract the entire archive. Open a terminal in the extracted QuantumShield
folder. Go and administrator access are unnecessary. Reinstalling replaces
the previous CLI in the same user directory without changing your keys.

**macOS or Linux** — run these commands. Add the export line to your shell
profile if ~/.local/bin is missing from PATH in new terminals.

```sh
sh ./install.sh
export PATH="$HOME/.local/bin:$PATH"
qtmshd version
```

**Windows x64** — in PowerShell run the following. This adds the installation
directory to your user PATH. If your organization blocks scripts, follow its
software policy. You can also run the extracted executable directly with
`.\qtmshd.exe version` after verifying the package.

```powershell
.\install.ps1
qtmshd version
```

## Try it with test data

Open a new empty folder in your terminal. Use a disposable key pair.

```sh
echo "Hello QuantumShield" > message.txt
qtmshd keygen --public public.key --private private.key
qtmshd encrypt --input message.txt --output message.qenc --public-key public.key --no-overwrite
qtmshd decrypt --input message.qenc --output recovered.txt --private-key private.key --no-overwrite
cat recovered.txt
```

You should see **Hello QuantumShield**. File commands are normally silent.
Run `qtmshd help` for all commands. Encryption and decryption replace regular
outputs by default. Keep `--no-overwrite` to prevent replacement.

Choose distinct new filenames. If key generation fails, do not share any file
from that attempt. Test recovery before sharing a public key. If you shared a
private key, replace the key pair and review any files encrypted for it.

The sample private key is unencrypted. Never share it. To protect a new key,
append `--passphrase-file PATH` to keygen and decrypt, pointing to a separate
protected, single-line file containing a strong 12–1024 byte passphrase.
Keep it separate from the key and its backups.

## Beta 3 options

Check that `qtmshd version` prints `0.3.0-beta.3`. Supply each option once. Use `--input=-report.txt` for a filename starting with a dash. Choose regular files instead of named pipes.

Use `-i` for `--input` and `-o` for `--output` on encrypt and decrypt.
Keygen and decrypt also accept `--passphrase VALUE` for protected keys.
Inline values must contain 12–1024 bytes without whitespace. Use only one
passphrase option. Prefer the file option because shell history and process
listings can expose inline values. See the [full guide](learning/v0.3.0-beta.3.md).

## File size limits

Run `qtmshd help` on both computers. Versions from v0.3.0-alpha.1 through v0.3.0-beta.3 support 1 TiB. Older builds support 64 MiB.
If both builds show 1 TiB, use the same commands for larger files.
Leave space for the full output file, including encryption overhead.

This experimental preview is for synthetic data. See SECURITY.md for reporting
instructions. The installer checks for damaged executable files. Verify the
archive signature independently before trusting its contents.

For help, feedback or private security reports, email [admin@sbsorbit.com](mailto:admin@sbsorbit.com).
Never send private keys, passphrases or personal data.
