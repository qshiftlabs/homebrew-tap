class Qshift < Formula
  desc "Find quantum-vulnerable and weak cryptography in code, keys and servers"
  homepage "https://qshiftlabs.com"
  version "0.2.74"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/qshiftlabs/qshift/releases/download/v0.2.74/qshift_darwin_arm64.tar.gz"
      sha256 "6d8bb5a0379861053033883e0865be1b18552d292965a668d56923c3b11a5996"
    end
    on_intel do
      url "https://github.com/qshiftlabs/qshift/releases/download/v0.2.74/qshift_darwin_amd64.tar.gz"
      sha256 "c7119a6e3831241cc9ab23d72d92d7dffd9633dcbf5fd9b15f0a912191b4271a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qshiftlabs/qshift/releases/download/v0.2.74/qshift_linux_arm64.tar.gz"
      sha256 "5837a8420e3305de6f43a5b915fead1a44163f92a5135e7b361845592072a769"
    end
    on_intel do
      url "https://github.com/qshiftlabs/qshift/releases/download/v0.2.74/qshift_linux_amd64.tar.gz"
      sha256 "70938dbab49655f55d0460e64df21f7a4995eb77e5f32e1bf3f2b46257f2b75b"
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
