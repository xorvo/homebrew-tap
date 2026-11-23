class Aw < Formula
  desc "Isolated workspaces for AI agents, with a tmux-based live dashboard"
  homepage "https://github.com/xorvo/aw"
  version "1.20.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xorvo/aw/releases/download/v1.20.0/aw-v1.20.0-aarch64-apple-darwin.tar.gz"
      sha256 "b7121b18aa88566023e7f97e82445eadaaac6ce70e778d12cafedd4f012ea3e6"
    end
    on_intel do
      url "https://github.com/xorvo/aw/releases/download/v1.20.0/aw-v1.20.0-x86_64-apple-darwin.tar.gz"
      sha256 "3812a65ed59c8979c1419557d9e7c9d22d7033fe4ad6ee6b0f7569e2aaeede52"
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
