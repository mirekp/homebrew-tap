cask "atx2at-app" do
  version "0.1"
  sha256 "c2b15c6a294614587bb3cdf7d22c58ab716e7e6923ed30a7a5f8a893be925232"

  url "https://github.com/mirekp/ATX2AT-mac/releases/download/v#{version}/ATX2AT-#{version}.zip"
  name "ATX2AT Smart Converter"
  desc "Configuration tool for the ATX2AT Smart Converter"
  homepage "https://github.com/mirekp/ATX2AT-mac"

  depends_on formula: "avrdude"
  depends_on macos: :sonoma

  app "ATX2AT.app"

  zap trash: "~/Library/Preferences/com.dependency-injection.atx2at.plist"
end
