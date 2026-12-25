class Askgit < Formula
  desc "Query local Git history with SQL"
  homepage "https://github.com/patrickdevivo/askgit"
  version "1.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/patrickdevivo/askgit/releases/download/v1.5.1/askgit-aarch64-apple-darwin.tar.gz"
      sha256 "2cf9bea2b3943da683798ea4f238231e43ee68797470077ea7c0ece08bab581a"
    end
    on_intel do
      url "https://github.com/patrickdevivo/askgit/releases/download/v1.5.1/askgit-x86_64-apple-darwin.tar.gz"
      sha256 "165e38024973a3ca2b55244dbb48da4cd08d2c963bd478d27528852c76cb5186"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/patrickdevivo/askgit/releases/download/v1.5.1/askgit-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5af9fddd7e7d1d8b32147790ba7d26839922517edb4f88e85a84f024af101741"
    end
    on_intel do
      url "https://github.com/patrickdevivo/askgit/releases/download/v1.5.1/askgit-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4b2c089f1d53a11f43dd766f48a4384a9f4fa9810d0cd993de2ad0266ca8e16b"
    end
  end

  def install
    bin.install "askgit"
    generate_completions_from_executable(bin/"askgit", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/askgit --version")
  end
end
