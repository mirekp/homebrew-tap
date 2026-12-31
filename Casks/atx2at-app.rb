cask "atx2at-app" do
  version "0.2"
  sha256 "dc61fbd3e7e731a401ab51439556bd605611af2f6f90aee79201fab1ac25bd96"

  url "https://github.com/mirekp/ATX2AT-mac/releases/download/v#{version}/ATX2AT-#{version}.zip"
  name "ATX2AT Smart Converter"
  desc "Configuration tool for the ATX2AT Smart Converter"
  homepage "https://github.com/mirekp/ATX2AT-mac"

  depends_on formula: "avrdude"
  depends_on macos: :sonoma

  app "ATX2AT.app"

  zap trash: "~/Library/Preferences/com.dependency-injection.atx2at.plist"
end
