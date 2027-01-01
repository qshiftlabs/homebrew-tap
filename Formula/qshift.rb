class Qshift < Formula
  desc "Find quantum-vulnerable and weak cryptography in code, keys and servers"
  homepage "https://qshiftlabs.com"
  version "0.2.72"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/qshiftlabs/qshift/releases/download/v0.2.72/qshift_darwin_arm64.tar.gz"
      sha256 "73462af596a7d0021118d0de18eb25969de83a54cc5a8d4fd1c66be867d7dce4"
    end
    on_intel do
      url "https://github.com/qshiftlabs/qshift/releases/download/v0.2.72/qshift_darwin_amd64.tar.gz"
      sha256 "d9667c89674215f3a9fd478ca635b2348953f40d8594c3f654e466e716086974"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qshiftlabs/qshift/releases/download/v0.2.72/qshift_linux_arm64.tar.gz"
      sha256 "cd0923989967fdcd492323021cf0809aa7833ab65db81df8e8404632e5631593"
    end
    on_intel do
      url "https://github.com/qshiftlabs/qshift/releases/download/v0.2.72/qshift_linux_amd64.tar.gz"
      sha256 "0f0ce387a7925667f5255624ec2d0b68b8f2d056f3324a4314b344c0183dfdde"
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
