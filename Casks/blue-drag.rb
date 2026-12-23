cask "blue-drag" do
  version "1.0.0-beta.11"
  # shasum -a 256 Blue-Drag-1.0.0-beta.11.dmg
  sha256 "d3c57c8bbfc098b86ef098540aed2d88fc8333b011de6c8fbd6f64d520e828dd"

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
