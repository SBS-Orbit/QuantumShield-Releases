# QuantumShield CLI · SBS Orbit

Encrypt and recover small files offline with `qtmshd`. The CLI uses ML-KEM-768
for key establishment, HKDF-SHA256 for key derivation and AES-256-GCM for the data.

**Developer preview for authorized evaluation with synthetic data only.**
Read the [proprietary terms](LICENSE) before use. Public download availability
does not grant production or redistribution rights. The executable includes
Go components under the [Go licence](GO-LICENSE).

[Downloads](https://github.com/SBS-Orbit/QuantumShield-Releases/releases) · [Release notes](CHANGELOG.md) · [Security](SECURITY.md) · [SBS Orbit](https://sbsorbit.com)

## Choose a download

Open the desired release, expand Assets and download **one executable and
SHA256SUMS from that same release**. Go is not required. The automatically
generated source archives contain the public documentation.

| Platform | Executable |
|---|---|
| macOS Apple silicon | `qtmshd-darwin-arm64` |
| macOS Intel | `qtmshd-darwin-amd64` |
| Linux ARM64 | `qtmshd-linux-arm64` |
| Linux x86-64 | `qtmshd-linux-amd64` |
| Windows x64 | `qtmshd-windows-amd64.exe` |

## Verify and run

Use a trusted copy of the checksum list. A matching hash alone does not
authenticate the publisher. Stop if verification fails or your operating
system blocks the executable. Preview binaries are unsigned.

### macOS and Linux

Run from the download directory. The commands select the executable for your
system and install it in your own home directory.

```sh
(
  set -eu
  case "$(uname -s)" in Darwin) os=darwin;; Linux) os=linux;; *) exit 1;; esac
  case "$(uname -m)" in arm64|aarch64) arch=arm64;; x86_64) arch=amd64;; *) exit 1;; esac
  file="qtmshd-$os-$arch"
  if [ "$os" = darwin ]; then
    grep "  $file$" SHA256SUMS | shasum -a 256 -c -
  else
    grep "  $file$" SHA256SUMS | sha256sum -c -
  fi
  mkdir -p "$HOME/.local/bin"
  install -m 755 "$file" "$HOME/.local/bin/qtmshd"
)
```

After successful verification and installation, run:

```sh
export PATH="$HOME/.local/bin:$PATH"
qtmshd version
qtmshd help
```

Add the export line to your shell profile for future sessions.

### Windows PowerShell

Run from the download directory. The PATH update applies to this session.

```powershell
$file = 'qtmshd-windows-amd64.exe'
$hash = (Get-FileHash $file -Algorithm SHA256).Hash
if ((Get-Content SHA256SUMS) -notcontains "$hash  $file") { throw 'Checksum mismatch' }
$dir = Join-Path $env:LOCALAPPDATA 'QuantumShield'
New-Item -ItemType Directory -Force -Path $dir | Out-Null
Copy-Item $file (Join-Path $dir 'qtmshd.exe')
$env:Path = "$dir;$env:Path"
qtmshd version
qtmshd help
```

## Try a round trip

Use a fresh private directory and an existing sample file called `message.txt`.
Keep the unencrypted private key secret. Exchange only verified public keys.

```sh
qtmshd keygen --public public.key --private private.key
qtmshd encrypt --input message.txt --output message.qenc --public-key public.key --no-overwrite
qtmshd decrypt --input message.qenc --output recovered.txt --private-key private.key --no-overwrite
```

Compare the recovered file with the original. Maximum plaintext size is 64 MiB.
Encryption and decryption replace existing outputs unless you use
`--no-overwrite`. Key generation always requires fresh paths. Key generation
and exclusive writes require hard-link support.
