"""Generate Zaha's formula from its published, per-platform CLI checksums."""
import re
from pathlib import Path
from urllib.request import urlopen

BASE = "https://zaha.horvo.me/downloads"
FORMULA = Path("Formula/zaha.rb")


def field(path, pattern):
    with urlopen(f"{BASE}/{path}", timeout=30) as response:
        value = response.read(1024).decode("ascii").strip()
    match = re.fullmatch(pattern, value)
    if not match:
        raise ValueError(f"Invalid release metadata at {path}")
    return match[1]


def generate():
    commit = field("current", r"([a-f0-9]{40})")
    version = field(f"{commit}/version", r"(\d+\.\d+\.\d+)")
    previous = FORMULA.read_text() if FORMULA.exists() else ""
    if f"/{commit}/" in previous:
        return
    revision = ""
    if f'  version "{version}"' in previous:
        match = re.search(r"^  revision (\d+)$", previous, re.M)
        revision = f"  revision {int(match[1]) + 1 if match else 1}\n"
    blocks = []
    for os_name, suffix in [("macos", "apple-darwin"), ("linux", "unknown-linux-gnu")]:
        lines = [f"  on_{os_name} do"]
        for cpu, arch in [("arm", "aarch64"), ("intel", "x86_64")]:
            name = f"zaha-{arch}-{suffix}"
            path = f"{commit}/{name}"
            digest = field(f"{path}.sha256", rf"([a-f0-9]{{64}})\s+\*?{re.escape(name)}")
            lines.extend([f"    on_{cpu} do", f'      url "{BASE}/{path}", using: :nounzip',
                          f'      sha256 "{digest}"', "    end"])
        blocks.append("\n".join(lines + ["  end"]))
    FORMULA.write_text(f'''class Zaha < Formula
  desc "Temporary email inboxes for automated signup tests"
  homepage "https://zaha.horvo.me"
  version "{version}"
{revision}  license "MIT"

''' + "\n\n".join(blocks) + '''

  def install
    bin.install Dir["zaha-*"].fetch(0) => "zaha"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zaha --version")
  end
end
''')


if __name__ == "__main__":
    generate()
