class Qshift < Formula
  desc "Find quantum-vulnerable and weak cryptography in code, keys and servers"
  homepage "https://qshiftlabs.com"
  version "0.2.70"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/qshiftlabs/qshift/releases/download/v0.2.70/qshift_darwin_arm64.tar.gz"
      sha256 "ba5bc85b62638bacf2b177fdbf8578400df08b6ee51ca9ab139c36014206d997"
    end
    on_intel do
      url "https://github.com/qshiftlabs/qshift/releases/download/v0.2.70/qshift_darwin_amd64.tar.gz"
      sha256 "e24b1eacd67075dafc7300b0790d071f27f62eca50a89c1484d78a8e8d349288"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qshiftlabs/qshift/releases/download/v0.2.70/qshift_linux_arm64.tar.gz"
      sha256 "63086412f236d2fbcddf87ed513cf87c4ca3a9eee450c62402492ea483d718ce"
    end
    on_intel do
      url "https://github.com/qshiftlabs/qshift/releases/download/v0.2.70/qshift_linux_amd64.tar.gz"
      sha256 "0a4f2a7653d20c620ac98cd4f0f08c302ea5e5495279f87f81b8faaf582a811c"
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
