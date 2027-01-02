class Aw < Formula
  desc "Isolated AI agent workspaces with a Rex dashboard"
  homepage "https://github.com/xorvo/aw"
  version "3.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xorvo/aw/releases/download/v3.2.0/aw-v3.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "555685900c1ad5d098caf17b8a43b18897480d9e8c38c73aa3b4a0dd36f37de6"
    end
    on_intel do
      url "https://github.com/xorvo/aw/releases/download/v3.2.0/aw-v3.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "5d34cc944608f84440e5ad42b255fe70040da38668f329d1d27829bcdd8b6d77"
    end
  end

  depends_on :macos
  depends_on "git"

  def install
    bin.install "aw"
  end

  def caveats
    <<~EOS
      Run `aw install` once to set up your shell, agents and Rex shortcuts.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aw --version")
  end
end
