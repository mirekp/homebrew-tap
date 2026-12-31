class Atx2at < Formula
  desc "Command-line tool for the ATX2AT Smart Converter"
  homepage "https://github.com/mirekp/ATX2AT-mac"
  url "https://github.com/mirekp/ATX2AT-mac/releases/download/v0.2/atx2at-cli-0.2.zip"
  version "0.2"
  sha256 "a2bfb1f92036bb52f54e164f824304185c13abde94380805b7ae8e099e87b0a9"
  license all_of: ["MIT", "GPL-3.0-only"] # GPL: the converter firmware

  depends_on "avrdude"
  depends_on macos: :sonoma

  def install
    bin.install "bin/atx2at"
    # The tool looks for the firmware in ../share/atx2at, seen from the binary.
    pkgshare.install Dir["share/atx2at/*"]
  end

  test do
    assert_match "Usage: atx2at <command>", shell_output("#{bin}/atx2at help")
    assert_match "Unknown command", shell_output("#{bin}/atx2at nonsense 2>&1", 64)
    assert_path_exists pkgshare/"ucafw121.hex"
  end
end
