class Aw < Formula
  desc "Isolated workspaces for AI agents, with a tmux-based live dashboard"
  homepage "https://github.com/xorvo/aw"
  version "1.20.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xorvo/aw/releases/download/v1.20.1/aw-v1.20.1-aarch64-apple-darwin.tar.gz"
      sha256 "cd4b52686f08733dde3beb69ada4a67e56f859b662a8965d9e5cb8f4f4e50250"
    end
    on_intel do
      url "https://github.com/xorvo/aw/releases/download/v1.20.1/aw-v1.20.1-x86_64-apple-darwin.tar.gz"
      sha256 "3e1be3c49de69ef472e2d831079772d8449d3d533c897f8c366f811fa42fdad9"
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
      Get started:
        aw install all      # shell hook + agent hooks + tmux bindings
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
