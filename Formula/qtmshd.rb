class Qtmshd < Formula
  desc "Encrypt files offline with ML-KEM and AES-GCM"
  homepage "https://sbsorbit.com"
  version "0.3.0-beta.4"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.4/QuantumShield-macOS-AppleSilicon.tar.gz"
      sha256 "b4b7fb19a73730c993a77850b29a53093b2922e3396db7afda0b3f708415bc50"
    end
    on_intel do
      url "https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.4/QuantumShield-macOS-Intel.tar.gz"
      sha256 "f7b78749ef56d83a6ec886aaf96996f3444af53dea2c2a284e4f09c862d3dbb6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.4/QuantumShield-Linux-ARM64.tar.gz"
      sha256 "e4ad38a54c5926a7ee4e25e383a94b6dd6a4cd830146cbeb9abe0e69445728ab"
    end
    on_intel do
      url "https://github.com/SBS-Orbit/QuantumShield-Releases/releases/download/v0.3.0-beta.4/QuantumShield-Linux-x64.tar.gz"
      sha256 "1792153787e7f2016811d4fa2eb7fbe61033538f03f287ebacdca953007d91e1"
    end
  end

  def install
    bin.install "qtmshd"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/qtmshd version").strip
  end
end
