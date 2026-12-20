class Aw < Formula
  desc "Isolated AI agent workspaces with a Rex or tmux dashboard"
  homepage "https://github.com/xorvo/aw"
  version "2.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xorvo/aw/releases/download/v2.1.0/aw-v2.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "97fa0143bd79505d9400e1ea46d8fd52344def699d6d3c7a276877abbc87aa01"
    end
    on_intel do
      url "https://github.com/xorvo/aw/releases/download/v2.1.0/aw-v2.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "871d514af555ff08f9600feae0cf501187a98932d42c143afb8a0abb5c5c8a47"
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
