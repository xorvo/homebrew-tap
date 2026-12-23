class Aw < Formula
  desc "Isolated AI agent workspaces with a Rex or tmux dashboard"
  homepage "https://github.com/xorvo/aw"
  version "2.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xorvo/aw/releases/download/v2.5.1/aw-v2.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "4d2093e3b525d923eeca53831bcc638f1d3a1c70d93948067797ffa0ea0b4e7d"
    end
    on_intel do
      url "https://github.com/xorvo/aw/releases/download/v2.5.1/aw-v2.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "90ba57fc2633c4a7e24ecdc2d97c5434e50e86cf3c5dbb9a6a5bb068c1366c42"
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

      Run aw install all once. After brew upgrade aw, opening a workspace
      refreshes managed integrations and checks for newly installed agents.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aw --version")
  end
end
