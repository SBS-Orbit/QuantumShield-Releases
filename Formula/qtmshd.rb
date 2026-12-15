class Qtmshd < Formula
  desc "Encrypt files offline with ML-KEM and AES-GCM"
  homepage "https://sbsorbit.com"
  version "0.2.0-alpha.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.2.0-alpha.2/QuantumShield-macOS-AppleSilicon.tar.gz"
      sha256 "73e5b6c5e9a35bc0335469757c553d098b05459b097831e94b24a785285f1823"
    end
    on_intel do
      url "https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.2.0-alpha.2/QuantumShield-macOS-Intel.tar.gz"
      sha256 "116fc40dde9f9bc1ef4ab37478920a4d8e16c4bbd57e263b0c12167d0b9f34fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.2.0-alpha.2/QuantumShield-Linux-ARM64.tar.gz"
      sha256 "2c74b5ec94744659bb6051dbe6ed846c64dcd5d0b0ae0de08104435fc02ab55e"
    end
    on_intel do
      url "https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.2.0-alpha.2/QuantumShield-Linux-x64.tar.gz"
      sha256 "96cf009b05abf6d711024ee196d2bf8659e8d188df6227bed79389479c3e28ad"
    end
  end

  def install
    bin.install "qtmshd"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/qtmshd version").strip
  end
end
