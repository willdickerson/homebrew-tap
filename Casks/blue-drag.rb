cask "blue-drag" do
  version "1.0.0"
  # shasum -a 256 Blue-Drag-1.0.0.dmg
  sha256 "8f9b9dab2ddbc15d365cbfa0615d0c0f54c70a618125def367170073f6ad33e9"

  url "https://github.com/willdickerson/blue-drag-releases/releases/download/v#{version}/Blue-Drag-#{version}.dmg"
  name "Blue Drag"
  desc "Learn music by ear: slow down, loop and save phrases"
  homepage "https://bluedrag.app/"

  # Match (or lower) the project's MACOSX_DEPLOYMENT_TARGET.
  depends_on macos: :ventura

  auto_updates true

  app "Blue Drag.app"

  # yt-dlp and deno are bundled inside the app, so no dependencies are needed.

  zap trash: [
    "~/Library/Application Support/Shed",
    "~/Library/Preferences/net.willdickerson.Shed.plist",
    "~/Library/Preferences/studio.thornbill.shed.plist",
    "~/Library/Caches/studio.thornbill.shed",
  ]
end
