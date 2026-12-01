class Orcux < Formula
  desc "Git worktrees, ports and terminals for several coding agents at once"
  homepage "https://github.com/borjamrd/orcux"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/borjamrd/orcux/releases/download/v0.5.1/orcux-aarch64-apple-darwin.tar.gz"
      sha256 "bb6ba4dc485e0ec0a5f54ea099ae076ff9f139f78263b2ae42e9f5aa13813b3b"
    end
    on_intel do
      url "https://github.com/borjamrd/orcux/releases/download/v0.5.1/orcux-x86_64-apple-darwin.tar.gz"
      sha256 "1218b0cb1af666298efaa0f3280eac25fd09293dd253f7b676351c9dffcff44b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/borjamrd/orcux/releases/download/v0.5.1/orcux-aarch64-unknown-linux-musl.tar.gz"
      sha256 "75e7150a53eff5a21c244f98ca99803a19665a0cf50b077a8a1fae0ad85e509c"
    end
    on_intel do
      url "https://github.com/borjamrd/orcux/releases/download/v0.5.1/orcux-x86_64-unknown-linux-musl.tar.gz"
      sha256 "02c58c4d1ba2c39802beea17f688a8b7a697c310fa813047620f010ad717767a"
    end
  end

  def install
    bin.install "orcux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orcux --version")
  end
end
