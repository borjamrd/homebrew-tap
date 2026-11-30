class Orcux < Formula
  desc "Git worktrees, ports and terminals for several coding agents at once"
  homepage "https://github.com/borjamrd/orcux"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/borjamrd/orcux/releases/download/v0.5.0/orcux-aarch64-apple-darwin.tar.gz"
      sha256 "afa4b0313945a7961343a8f91b6357a856a651e586b76a7321b2dbc58efa338e"
    end
    on_intel do
      url "https://github.com/borjamrd/orcux/releases/download/v0.5.0/orcux-x86_64-apple-darwin.tar.gz"
      sha256 "dbbd672da07c5ac16fe4160099ee45c4cccae617164848be91967a8582297638"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/borjamrd/orcux/releases/download/v0.5.0/orcux-aarch64-unknown-linux-musl.tar.gz"
      sha256 "99593cb65a9e84a13e167bd5d62cc7183ecdccae870f70dbda41a5525b9148c2"
    end
    on_intel do
      url "https://github.com/borjamrd/orcux/releases/download/v0.5.0/orcux-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d709e91c1ee70a4140a40cb7a6762d27f141d4f6304091b9122a3309b6f45d15"
    end
  end

  def install
    bin.install "orcux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orcux --version")
  end
end
