class Qshift < Formula
  desc "Find quantum-vulnerable and weak cryptography in code, keys and servers"
  homepage "https://qshiftlabs.com"
  version "0.2.68"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/qshiftlabs/qshift/releases/download/v0.2.68/qshift_darwin_arm64.tar.gz"
      sha256 "ffe753e9dcdbbf66a47b946f005cc6a53ffddcef7ed7850416ec94dc4758fe94"
    end
    on_intel do
      url "https://github.com/qshiftlabs/qshift/releases/download/v0.2.68/qshift_darwin_amd64.tar.gz"
      sha256 "fd2e7c49a1622ed5002bc7a98fe1bd1c6b81ecd3722c623c398a62843b44b5ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qshiftlabs/qshift/releases/download/v0.2.68/qshift_linux_arm64.tar.gz"
      sha256 "89bee37e2fdca4ae7b17a0c493f3743aa0e070ef0c6a974361a542f1c719ed0f"
    end
    on_intel do
      url "https://github.com/qshiftlabs/qshift/releases/download/v0.2.68/qshift_linux_amd64.tar.gz"
      sha256 "8279d4687cf9c244900b64af0325e65659956fabdcd82ff0a02ceb4d6c027e03"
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
