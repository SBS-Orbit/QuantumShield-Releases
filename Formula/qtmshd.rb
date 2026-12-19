class Qtmshd < Formula
  desc "Encrypt files offline with ML-KEM and AES-GCM"
  homepage "https://sbsorbit.com"
  version "0.3.0-beta.3"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.3/QuantumShield-macOS-AppleSilicon.tar.gz"
      sha256 "2b81707e3849bdfc09b80872d598aef0c56766e69492b6900012099a78865f50"
    end
    on_intel do
      url "https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.3/QuantumShield-macOS-Intel.tar.gz"
      sha256 "f19d849bcf6e6c8961a7bdf72e35d4d7a3c59e872aca3a84cfdb9e575c3d1af2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.3/QuantumShield-Linux-ARM64.tar.gz"
      sha256 "0f84f31a9031e68f401080e6d0b1963bb4bdeb7097f7b750d5ef48324ad9cd6e"
    end
    on_intel do
      url "https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.3/QuantumShield-Linux-x64.tar.gz"
      sha256 "ac5e80ec455c9309a06ba8975a4bb5ed4944021e994d63aec2727b056f9d8073"
    end
  end

  def install
    bin.install "qtmshd"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/qtmshd version").strip
  end
end
