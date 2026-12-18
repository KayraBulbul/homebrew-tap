class Trail < Formula
  desc "Shared project log of where you left off for you and your AI coding agents"
  homepage "https://github.com/KayraBulbul/Trail"
  version "1.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/KayraBulbul/Trail/releases/download/v1.2.2/trail-macos-aarch64.tar.gz"
      sha256 "c8ceb5fe6177356a249259ce64dc8b5a331d2befe590e46a0c189d7f11ba8635"
    end

    on_intel do
      url "https://github.com/KayraBulbul/Trail/releases/download/v1.2.2/trail-macos-x86_64.tar.gz"
      sha256 "ee4f40a4c3c6ed53c4400fb3372a77f421964227474ee4415de53ec14424c9ed"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/KayraBulbul/Trail/releases/download/v1.2.2/trail-linux-x86_64.tar.gz"
    sha256 "34714de42c549b46e9d74c711c1720fccd6bfd2ba8bec50036f720ec07b0266d"
  end

  def install
    bin.install "trail"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trail --version")
  end
end
