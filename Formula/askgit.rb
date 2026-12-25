class Askgit < Formula
  desc "Query local Git history with SQL"
  homepage "https://github.com/patrickdevivo/askgit"
  version "1.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/patrickdevivo/askgit/releases/download/v1.4.0/askgit-aarch64-apple-darwin.tar.gz"
      sha256 "1e1ffc82cb3e55d5559214f5eb41ccf04b2c0979e6d7714e0eade7c6e77faca5"
    end
    on_intel do
      url "https://github.com/patrickdevivo/askgit/releases/download/v1.4.0/askgit-x86_64-apple-darwin.tar.gz"
      sha256 "650f594f8a1740107ba0260f1bb4a0d53e90a1f5be474320f7522a8a261444f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/patrickdevivo/askgit/releases/download/v1.4.0/askgit-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9c776f4ab1043c3807da0c108c741cc359ac132dbf3dfa8ff62f3e21739add2f"
    end
    on_intel do
      url "https://github.com/patrickdevivo/askgit/releases/download/v1.4.0/askgit-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ac0204fe906563842ee50dbcfa41a6ebfc2b8bd3a74119a1d0e68e506c6fc71c"
    end
  end

  def install
    bin.install "askgit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/askgit --version")
  end
end
