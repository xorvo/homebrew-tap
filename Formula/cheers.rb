class Cheers < Formula
  desc "Delightful macOS notification tool"
  homepage "https://github.com/xorvo/cheers"
  url "https://github.com/xorvo/cheers/archive/refs/tags/v3.3.0.tar.gz"
  sha256 "9bbbacc375df39f725d6abe0b5a1fb1e2f843317f6f724b61526fcd2169c466d"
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
