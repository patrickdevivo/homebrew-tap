class Askgit < Formula
  desc "Query local Git history with SQL"
  homepage "https://github.com/patrickdevivo/askgit"
  version "1.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/patrickdevivo/askgit/releases/download/v1.3.0/askgit-aarch64-apple-darwin.tar.gz"
      sha256 "3be299f402f38e3c817c4b951e7f1c9103be19871871e4c49f7739e38ef0237f"
    end
    on_intel do
      url "https://github.com/patrickdevivo/askgit/releases/download/v1.3.0/askgit-x86_64-apple-darwin.tar.gz"
      sha256 "1a697a5993f68a68566e037b714039c39bcf5fccb26f0c2cd74f9592bb295a8a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/patrickdevivo/askgit/releases/download/v1.3.0/askgit-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1d0ba5a5bbd2db2944f7a4417e22076c80452ca666090633a8f548c2d3c95359"
    end
    on_intel do
      url "https://github.com/patrickdevivo/askgit/releases/download/v1.3.0/askgit-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c152283d3bd44a62a757c5224ca8227e519c23b3937b5a0e2966c4927c649dd4"
    end
  end

  def install
    bin.install "askgit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/askgit --version")
  end
end
