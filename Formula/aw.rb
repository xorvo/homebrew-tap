class Aw < Formula
  desc "Isolated AI agent workspaces with a Rex or tmux dashboard"
  homepage "https://github.com/xorvo/aw"
  version "2.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xorvo/aw/releases/download/v2.0.0/aw-v2.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "305a58e0a36f362e65bca5747538f70afdafa692d9e7aba3b04a21f94b66cae7"
    end
    on_intel do
      url "https://github.com/xorvo/aw/releases/download/v2.0.0/aw-v2.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "8c446496045be8277087b9547c751302b05e79e3cb128358c14dbae303e4bd58"
    end
  end

  depends_on :macos
  depends_on "git"
  depends_on "tmux"

  def install
    bin.install "aw"
  end

  def caveats
    <<~EOS
      Moving from tmux to Rex? Keep tmux open and run aw migrate --dry-run.

      Get started:
        aw install all      # shell and agent hooks, Rex or tmux bindings
        aw edit-config      # configure your repos / local files
        aw init             # materialize the default base
        aw create my-task   # create a workspace
        aw dash             # open the agent dashboard

      Upgrade later: `brew upgrade aw` — or use the built-in
      `aw self update` which fetches the same release tarballs.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aw --version")
  end
end
