class Qshift < Formula
  desc "Find quantum-vulnerable and weak cryptography in code, keys and servers"
  homepage "https://qshiftlabs.com"
  version "0.2.73"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/qshiftlabs/qshift/releases/download/v0.2.73/qshift_darwin_arm64.tar.gz"
      sha256 "249d2d49df6719c8f03d865011e33b48c553c4904a82678cb7dbd53e1a3264cf"
    end
    on_intel do
      url "https://github.com/qshiftlabs/qshift/releases/download/v0.2.73/qshift_darwin_amd64.tar.gz"
      sha256 "1c2a4ad4d81959d31bb93e1d5ebfd70a65523003dbd01979c9b78d1556fcc3f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qshiftlabs/qshift/releases/download/v0.2.73/qshift_linux_arm64.tar.gz"
      sha256 "9dd43e0635d6f44b4c1496ea80e109e4354fdcf23239cb41005f2fab81dff4d7"
    end
    on_intel do
      url "https://github.com/qshiftlabs/qshift/releases/download/v0.2.73/qshift_linux_amd64.tar.gz"
      sha256 "b97e0206b58d4214c57d5617e4140efb0fd47b5ac985b5f0b475e9d0a23f0288"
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
