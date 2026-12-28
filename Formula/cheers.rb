class Cheers < Formula
  desc "Delightful macOS notification tool"
  homepage "https://github.com/xorvo/cheers"
  url "https://github.com/xorvo/cheers/archive/refs/tags/v3.3.1.tar.gz"
  sha256 "f262a6389e771c8963d2e738fde68e9515902bd4a49546f51759b36c430fa759"
  license "MIT"

  def install
    # --disable-sandbox: SPM's own build sandbox can't nest inside Homebrew's
    system "make", "build", "VERSION=#{version}",
           "SWIFT_BUILD_FLAGS=--disable-sandbox"

    # Install the whole app bundle, then an exec wrapper (NOT a symlink:
    # symlinks break Bundle.main so notifications fail; NOT `open -n`:
    # that detaches stdio/exit codes, breaking --wait and `cheers run`).
    prefix.install "build/cheers.app"
    bin.write_exec_script prefix/"cheers.app/Contents/MacOS/cheers"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cheers --version")
    assert_match "Clink", shell_output("#{bin}/cheers sounds")
  end
end
