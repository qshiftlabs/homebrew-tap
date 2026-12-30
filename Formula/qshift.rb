class Qshift < Formula
  desc "Find quantum-vulnerable and weak cryptography in code, keys and servers"
  homepage "https://qshiftlabs.com"
  version "0.2.69"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/qshiftlabs/qshift/releases/download/v0.2.69/qshift_darwin_arm64.tar.gz"
      sha256 "f4cbe12db159912bf666c3b1013f4bfd7b90c308df96e144f54c4689d41c8a0d"
    end
    on_intel do
      url "https://github.com/qshiftlabs/qshift/releases/download/v0.2.69/qshift_darwin_amd64.tar.gz"
      sha256 "4280f0d1deefaf22303baafeb6fe55d99e87aa94385aaf5f71f012366ba9a8c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qshiftlabs/qshift/releases/download/v0.2.69/qshift_linux_arm64.tar.gz"
      sha256 "bb21057283ca4fa45135e08298363bc97336d483f31076aa59c63642b3b7cc26"
    end
    on_intel do
      url "https://github.com/qshiftlabs/qshift/releases/download/v0.2.69/qshift_linux_amd64.tar.gz"
      sha256 "84a9bc43bbb585d3ebcc422c8011226588e79af2547be22d1d02b34b6de732af"
    end
  end

  def install
    bin.install "qshift"
  end

  test do
    (testpath/"a.py").write "import hashlib\nh = hashlib.md5(b'x')\n"
    assert_match "py-hashlib-md5", shell_output("#{bin}/qshift scan #{testpath} --format json")
  end
end
