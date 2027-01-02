class Aw < Formula
  desc "Isolated AI agent workspaces with a Rex dashboard"
  homepage "https://github.com/xorvo/aw"
  version "3.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xorvo/aw/releases/download/v3.1.1/aw-v3.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "a47705c7f67faa05428894b5980aadc21698bd0140eb79c9f9628cb3fc78bdd4"
    end
    on_intel do
      url "https://github.com/xorvo/aw/releases/download/v3.1.1/aw-v3.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "a6c9dac02945e382eb672b39372e79751ffd4f43b3eba62d691cc5a375b827b9"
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
