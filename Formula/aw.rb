class Aw < Formula
  desc "Isolated workspaces for AI agents, with a tmux-based live dashboard"
  homepage "https://github.com/xorvo/aw"
  version "1.19.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xorvo/aw/releases/download/v1.19.0/aw-v1.19.0-aarch64-apple-darwin.tar.gz"
      sha256 "5b9abb0bf9f6fbfe2c8745889649668c5e481445b59138c927060c05c39ce585"
    end
    on_intel do
      url "https://github.com/xorvo/aw/releases/download/v1.19.0/aw-v1.19.0-x86_64-apple-darwin.tar.gz"
      sha256 "93688d5fc71a8e304899f99985b4ee924e09f1d73bb1597b352c68e857223549"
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
