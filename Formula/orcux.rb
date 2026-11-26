class Orcux < Formula
  desc "Git worktrees, ports and terminals for several coding agents at once"
  homepage "https://github.com/borjamrd/orcux"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/borjamrd/orcux/releases/download/v0.2.0/orcux-aarch64-apple-darwin.tar.gz"
      sha256 "dea259e13127d916f862ec092d00d1c97b889fef6093bca490d0b0f7e935f070"
    end
    on_intel do
      url "https://github.com/borjamrd/orcux/releases/download/v0.2.0/orcux-x86_64-apple-darwin.tar.gz"
      sha256 "7f0d39b4a3247b1883a28df3a6b0d860083de186629350cdf1e507eff8ebc1ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/borjamrd/orcux/releases/download/v0.2.0/orcux-aarch64-unknown-linux-musl.tar.gz"
      sha256 "edb0b79ce772af2475201af1d7092641a9d8f7f7ead4a753f8ed119e2c06142e"
    end
    on_intel do
      url "https://github.com/borjamrd/orcux/releases/download/v0.2.0/orcux-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ca988d7d59c8bffe222c5c853b320256d0a6573aeb17979220108d769e602801"
    end
  end

  def install
    bin.install "orcux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orcux --version")
  end
end
