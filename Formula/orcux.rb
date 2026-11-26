class Orcux < Formula
  desc "Git worktrees, ports and terminals for several coding agents at once"
  homepage "https://github.com/borjamrd/orcux"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/borjamrd/orcux/releases/download/v0.3.0/orcux-aarch64-apple-darwin.tar.gz"
      sha256 "0c3543411da8142f018f307e76ecc16c61e7b40ed0f7d93bc1d07485398789c9"
    end
    on_intel do
      url "https://github.com/borjamrd/orcux/releases/download/v0.3.0/orcux-x86_64-apple-darwin.tar.gz"
      sha256 "bc6f3f43a8c4ca6ce34340037d8abc203716d19b8e769ffbda61c1c0b37a9fa1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/borjamrd/orcux/releases/download/v0.3.0/orcux-aarch64-unknown-linux-musl.tar.gz"
      sha256 "71b6b78c9e5c313bb9e3dfd137743ef3ed776fdb0899c3f582ac0497a226f946"
    end
    on_intel do
      url "https://github.com/borjamrd/orcux/releases/download/v0.3.0/orcux-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c3b27db2df372497974e3857dbe239b3fc394bd5ceb0197e9adb046f31622fa9"
    end
  end

  def install
    bin.install "orcux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orcux --version")
  end
end
