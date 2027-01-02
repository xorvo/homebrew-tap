class Aw < Formula
  desc "Isolated AI agent workspaces with a Rex dashboard"
  homepage "https://github.com/xorvo/aw"
  version "3.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xorvo/aw/releases/download/v3.3.0/aw-v3.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "57476d3f5eca9a31b64b2324e6188f26bf15fbbea6b0ed2507d70e747d3264ce"
    end
    on_intel do
      url "https://github.com/xorvo/aw/releases/download/v3.3.0/aw-v3.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "96bdbc05c77ea9bf3b41f2b98f68ad0710d55c40557774f534ae97060944f7ad"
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
