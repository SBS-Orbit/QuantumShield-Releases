class Qtmshd < Formula
  desc "Encrypt files offline with ML-KEM and AES-GCM"
  homepage "https://sbsorbit.com"
  version "0.3.0-beta.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.1/QuantumShield-macOS-AppleSilicon.tar.gz"
      sha256 "f8f39b5ea2c2ecc06930b2ab800bba512a5e12712c2f6b1e3da5dddbc9604b85"
    end
    on_intel do
      url "https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.1/QuantumShield-macOS-Intel.tar.gz"
      sha256 "ceedae34b8f4db937f72997463271c2a7c7fb60f235db3e3ba328855f34bbabf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.1/QuantumShield-Linux-ARM64.tar.gz"
      sha256 "ee079c29427d35ccc286ac39bb48351fc32aee4df6d930aa422a30e23b564d79"
    end
    on_intel do
      url "https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.1/QuantumShield-Linux-x64.tar.gz"
      sha256 "bdbf17947991454668e8f0f9584e4ed79c3b2b76e6f5b32fd4cb67d724a52014"
    end
  end

  def install
    bin.install "qtmshd"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/qtmshd version").strip
  end
end
