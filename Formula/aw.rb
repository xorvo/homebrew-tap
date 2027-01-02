class Aw < Formula
  desc "Isolated AI agent workspaces with a Rex dashboard"
  homepage "https://github.com/xorvo/aw"
  version "3.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xorvo/aw/releases/download/v3.1.2/aw-v3.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "08587890dcab92b26e599025e8151958caf541a5979c024b5cdbea3e635c9900"
    end
    on_intel do
      url "https://github.com/xorvo/aw/releases/download/v3.1.2/aw-v3.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "71367ec1d9a83e52369c0ecb3f2858505175e2dc630b515aca3c19b6b10f0847"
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
