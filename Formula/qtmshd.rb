class Qtmshd < Formula
  desc "Encrypt files offline with ML-KEM and AES-GCM"
  homepage "https://sbsorbit.com"
  version "0.3.0-alpha.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-alpha.1/QuantumShield-macOS-AppleSilicon.tar.gz"
      sha256 "55cb9510106bb3542ab164bbab7392066a07bfa10d5c828637ef9ed02a3bf894"
    end
    on_intel do
      url "https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-alpha.1/QuantumShield-macOS-Intel.tar.gz"
      sha256 "7d6382dba2dc6002721d851f6f6c70b352d8d34dbd5b150d0d0370f6ac46bb46"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-alpha.1/QuantumShield-Linux-ARM64.tar.gz"
      sha256 "0ec6d43ce92f5055f92a59b1ceca385bb1df603296b9024bc0d76663710d74b2"
    end
    on_intel do
      url "https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-alpha.1/QuantumShield-Linux-x64.tar.gz"
      sha256 "20fe82babf01547ce445a1b85632737ef42fb4c8a34c5719797e71ca8d1fb9f2"
    end
  end

  def install
    bin.install "qtmshd"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/qtmshd version").strip
  end
end
