class Orcux < Formula
  desc "Git worktrees, ports and terminals for several coding agents at once"
  homepage "https://github.com/borjamrd/orcux"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/borjamrd/orcux/releases/download/v0.4.0/orcux-aarch64-apple-darwin.tar.gz"
      sha256 "b8c3b976228c794ec940a07c49455f68eda1b4e238613709696a401e4df0f467"
    end
    on_intel do
      url "https://github.com/borjamrd/orcux/releases/download/v0.4.0/orcux-x86_64-apple-darwin.tar.gz"
      sha256 "4e099190a77ae9718b538d7252f4d598896a850c1e0cff02c30bfbf1c9e80888"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/borjamrd/orcux/releases/download/v0.4.0/orcux-aarch64-unknown-linux-musl.tar.gz"
      sha256 "de9a9cb537fa86e6b3a73159bdc86d67a807c55ec6d125390bce73a5a2338ce2"
    end
    on_intel do
      url "https://github.com/borjamrd/orcux/releases/download/v0.4.0/orcux-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ca614e564fd26c6e488dcccae9200edbe057f2c1b01dd0d80d8b44a08ccd5092"
    end
  end

  def install
    bin.install "orcux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orcux --version")
  end
end
