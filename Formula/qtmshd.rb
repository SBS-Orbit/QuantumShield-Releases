class Qtmshd < Formula
  desc "Encrypt files offline with ML-KEM and AES-GCM"
  homepage "https://sbsorbit.com"
  version "0.2.0-alpha.3"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.2.0-alpha.3/QuantumShield-macOS-AppleSilicon.tar.gz"
      sha256 "4999b725198d0c47db4d626ba9ceb886253b8aeafebf08fdb89b294d1b03add4"
    end
    on_intel do
      url "https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.2.0-alpha.3/QuantumShield-macOS-Intel.tar.gz"
      sha256 "96999215cf82c20238dc6b24b1041d21c894a937913ee9f8bb252771ccc3bc1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.2.0-alpha.3/QuantumShield-Linux-ARM64.tar.gz"
      sha256 "ccbd6405d6e23e378c680287972d5bbf0c03f9496aacb7862c266d2888294696"
    end
    on_intel do
      url "https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.2.0-alpha.3/QuantumShield-Linux-x64.tar.gz"
      sha256 "f1f14e20738c4b05a8191ae675670dbfa8b5e30ade61a90aec838ce759b7e655"
    end
  end

  def install
    bin.install "qtmshd"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/qtmshd version").strip
  end
end
