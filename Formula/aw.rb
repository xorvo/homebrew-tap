class Aw < Formula
  desc "Isolated AI agent workspaces with a Rex or tmux dashboard"
  homepage "https://github.com/xorvo/aw"
  version "2.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xorvo/aw/releases/download/v2.5.0/aw-v2.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "2cbee7a3ccd961e815c6cb3a2af17656dee29fc55d4606bff8dfe998c43adf9a"
    end
    on_intel do
      url "https://github.com/xorvo/aw/releases/download/v2.5.0/aw-v2.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "9ac8de7782a125a5448ef931fa545d5be27f254a495ea85725fe3e7ff6cfc300"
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
