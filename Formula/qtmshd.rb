class Qtmshd < Formula
  desc "Encrypt files offline with ML-KEM and AES-GCM"
  homepage "https://sbsorbit.com"
  version "0.3.0-beta.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.2/QuantumShield-macOS-AppleSilicon.tar.gz"
      sha256 "360543110dbcbbfe6fea804f30ad1b0e227589e7ecf8d02306c2815c8a29fd1c"
    end
    on_intel do
      url "https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.2/QuantumShield-macOS-Intel.tar.gz"
      sha256 "b1d2620865b36e625aca4f00e481586916c965560d0da7d5feff46f5782c53e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.2/QuantumShield-Linux-ARM64.tar.gz"
      sha256 "c31bfbedf25505caa1f1ec07411ea37f93299ca5bfbcb906cfd2e3afb5c31e38"
    end
    on_intel do
      url "https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.2/QuantumShield-Linux-x64.tar.gz"
      sha256 "d01809870c403b5a9aee3a91cb3bbf722d5734842dcb1efad59653b2f793db59"
    end
  end

  def install
    bin.install "qtmshd"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/qtmshd version").strip
  end
end
