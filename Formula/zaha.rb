class Zaha < Formula
  desc "Temporary email inboxes for automated signup tests"
  homepage "https://zaha.horvo.me"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://zaha.horvo.me/downloads/f10461348dce63d7a2f8303787dc49cdf28184c2/zaha-aarch64-apple-darwin", using: :nounzip
      sha256 "bd56ffdafe23210228d1fa8c022bc742a5e68ec9b62e84a8b95e180c65d4969a"
    end
    on_intel do
      url "https://zaha.horvo.me/downloads/f10461348dce63d7a2f8303787dc49cdf28184c2/zaha-x86_64-apple-darwin", using: :nounzip
      sha256 "0bb45b6f35c5a841134125682faf8d1b3b8d4a1490d2be296d9689e4f7bac74c"
    end
  end

  on_linux do
    on_arm do
      url "https://zaha.horvo.me/downloads/f10461348dce63d7a2f8303787dc49cdf28184c2/zaha-aarch64-unknown-linux-gnu", using: :nounzip
      sha256 "226bbf66f8e3002d8981310823e6d6ff034726ba3aaf0075ca018b55af1f3720"
    end
    on_intel do
      url "https://zaha.horvo.me/downloads/f10461348dce63d7a2f8303787dc49cdf28184c2/zaha-x86_64-unknown-linux-gnu", using: :nounzip
      sha256 "951904f656baf53dfd1786c9b1779f7fd70d3b54a1ef2fc359283e0f90e164bf"
    end
  end

  def install
    bin.install Dir["zaha-*"].fetch(0) => "zaha"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zaha --version")
  end
end
