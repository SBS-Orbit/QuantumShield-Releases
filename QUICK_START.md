# Your first encrypted file

If you downloaded the universal Mac .pkg, open it directly and follow the
wizard. Open Finder → Go → Home → Applications → QuantumShield.command,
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

The sample private key is unencrypted. Never share it. To protect a new key,
append `--passphrase-file PATH` to keygen and decrypt, pointing to a separate
protected, single-line file containing a strong 12–1024 byte passphrase.
Keep it separate from the key and its backups.

## Beta 2 options

Use `-i` for `--input` and `-o` for `--output` on encrypt and decrypt.
Keygen and decrypt also accept `--passphrase VALUE` for protected keys.
Inline values must contain 12–1024 bytes without whitespace. Use only one
passphrase option. Prefer the file option because shell history and process
listings can expose inline values. See the [full guide](learning/v0.3.0-beta.2.md).

## File size limits

Run `qtmshd help` on both computers. Versions from v0.3.0-alpha.1 through v0.3.0-beta.2 support 1 TiB. Older builds support 64 MiB.
If both builds show 1 TiB, use the same commands for larger files.
Leave space for the full output file, including encryption overhead.

This experimental preview is for synthetic data. See SECURITY.md for reporting
instructions. The installer checks for damaged executable files. Verify the
archive signature independently before trusting its contents.

For help, feedback or private security reports, email [admin@sbsorbit.com](mailto:admin@sbsorbit.com).
Never send private keys, passphrases or personal data.
