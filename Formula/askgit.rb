class Askgit < Formula
  desc "Query local Git history with SQL"
  homepage "https://github.com/patrickdevivo/askgit"
  version "1.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/patrickdevivo/askgit/releases/download/v1.5.0/askgit-aarch64-apple-darwin.tar.gz"
      sha256 "6daabdd4e1a69a68073b08118b13a029cbc224254c6078531548a141ee3addb4"
    end
    on_intel do
      url "https://github.com/patrickdevivo/askgit/releases/download/v1.5.0/askgit-x86_64-apple-darwin.tar.gz"
      sha256 "878e3a215a05fe325c1d1e51dd24e324bee5bb17f59d68501a0b168d81fa9988"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/patrickdevivo/askgit/releases/download/v1.5.0/askgit-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1548c38d7647cdd10e107096837aa37332589dc4730c91bea89df637370c6751"
    end
    on_intel do
      url "https://github.com/patrickdevivo/askgit/releases/download/v1.5.0/askgit-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "258943c9d4d5908e91a70b453752f3e60e312002bdabb19182fc9cc50662b64e"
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
