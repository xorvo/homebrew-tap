class Aw < Formula
  desc "Isolated AI agent workspaces with a Rex or tmux dashboard"
  homepage "https://github.com/xorvo/aw"
  version "2.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xorvo/aw/releases/download/v2.4.0/aw-v2.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "5fdb8a8dae72e18f3d132e24090e8b234d2ee0a8d72bbe0e57d2b91f7ac59d1a"
    end
    on_intel do
      url "https://github.com/xorvo/aw/releases/download/v2.4.0/aw-v2.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "a74bb05f39416fe0e98cda0aaa4c74bdbaed8bdaa8efa67fe316ea7044262026"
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
