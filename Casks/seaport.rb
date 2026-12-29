cask "seaport" do
  version "1.3.2"
  sha256 "4710093f2c238c65b493c0dc3b591cf1c5e311ca6dc4f2a520ad5783b74a9313"

  url "https://github.com/samanx10/seaport/releases/download/v#{version}/SeaPort-#{version}.dmg"
  name "SeaPort"
  desc "Menu bar app that shows what's running on your localhost ports"
  homepage "https://seaport.samanp.xyz"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "SeaPort.app"

  # Builds aren't notarized yet; without this, Gatekeeper blocks the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/SeaPort.app"], must_succeed: false
  end

  uninstall quit: "com.seaport.app"

  zap trash: [
    "~/Library/Caches/com.seaport.app",
    "~/Library/HTTPStorages/com.seaport.app",
    "~/Library/Preferences/com.seaport.app.plist",
  ]
end
