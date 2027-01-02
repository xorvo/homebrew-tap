class Aw < Formula
  desc "Isolated AI agent workspaces with a Rex dashboard"
  homepage "https://github.com/xorvo/aw"
  version "3.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xorvo/aw/releases/download/v3.1.3/aw-v3.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "17212723720b5483dddb516a5303e238973a5a339069d596cd7ce7506e8e4a51"
    end
    on_intel do
      url "https://github.com/xorvo/aw/releases/download/v3.1.3/aw-v3.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "4daefa7720f1c096ddf884fc42832d1871c4832502536a9c995032d12bd3bbcb"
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
