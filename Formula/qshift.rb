class Qshift < Formula
  desc "Find quantum-vulnerable and weak cryptography in code, keys and servers"
  homepage "https://qshiftlabs.com"
  version "0.2.71"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/qshiftlabs/qshift/releases/download/v0.2.71/qshift_darwin_arm64.tar.gz"
      sha256 "121c506592acf377bb7c85be34b019c15bfbf229a37cf08800abafc9366e61f7"
    end
    on_intel do
      url "https://github.com/qshiftlabs/qshift/releases/download/v0.2.71/qshift_darwin_amd64.tar.gz"
      sha256 "9173894545acb64e7da3026b7c62025180c89b5de73e54a1da8697232241bde8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qshiftlabs/qshift/releases/download/v0.2.71/qshift_linux_arm64.tar.gz"
      sha256 "3bdb88886d8acf5ef6f0406ec4316c752acb263a761181c46ddc9e1687e0da27"
    end
    on_intel do
      url "https://github.com/qshiftlabs/qshift/releases/download/v0.2.71/qshift_linux_amd64.tar.gz"
      sha256 "11d42876ab66cd180e012399d844e58f21eac66ec8b5d86ad2174d3f20e61108"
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
