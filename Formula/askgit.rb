class Askgit < Formula
  desc "Query local Git history with SQL"
  homepage "https://github.com/patrickdevivo/askgit"
  version "1.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/patrickdevivo/askgit/releases/download/v1.6.0/askgit-aarch64-apple-darwin.tar.gz"
      sha256 "c16ebba4bab264f3b1e7627aeff6b5ed783de4ea21eb3fa8dc9a9a8b6897595b"
    end
    on_intel do
      url "https://github.com/patrickdevivo/askgit/releases/download/v1.6.0/askgit-x86_64-apple-darwin.tar.gz"
      sha256 "3c8ad0e3ebbdf0243db02418d06fa48ea829f247d63a22fc40829894a27049c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/patrickdevivo/askgit/releases/download/v1.6.0/askgit-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d3ce608f1ef613768f237cadefd5276a54c5f8aba7ac45a11f12bce2f7a4db8d"
    end
    on_intel do
      url "https://github.com/patrickdevivo/askgit/releases/download/v1.6.0/askgit-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cb0901505653584d4aa57a85561a9c31faa0f9175c2149dca5b3824d42512abf"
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
