cask "seaport" do
  version "1.2.0"
  sha256 "e51e8e1a6fb9643a45837910bdcaa9203de26db77ab0ffbe7775e8fb548398ba"

  url "https://github.com/samanx10/seaport/releases/download/v#{version}/SeaPort-#{version}.dmg",
      verified: "github.com/samanx10/seaport/"
  name "SeaPort"
  desc "Menu bar app that shows what's running on your localhost ports"
  homepage "https://seaport.samanp.xyz"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "SeaPort.app"

  # Builds aren't notarized yet; without this, Gatekeeper blocks the first launch.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/SeaPort.app"]
  end

  uninstall quit: "com.seaport.app"

  zap trash: [
    "~/Library/Caches/com.seaport.app",
    "~/Library/HTTPStorages/com.seaport.app",
    "~/Library/Preferences/com.seaport.app.plist",
  ]
end
