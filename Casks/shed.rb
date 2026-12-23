cask "shed" do
  version "1.0.0-beta.10"
  # shasum -a 256 Shed-1.0.0-beta.10.dmg
  sha256 "376373f54ed55b37dd7a1295203edb07269b8d5ea3f49039548a2698dc185fa3"

  url "https://github.com/willdickerson/shed-releases/releases/download/v#{version}/Shed-#{version}.dmg"
  name "Shed"
  desc "Local-only transcription tool for musicians"
  homepage "https://willdickerson.github.io/shed/"

  # Match (or lower) the project's MACOSX_DEPLOYMENT_TARGET.
  depends_on macos: :ventura

  auto_updates true

  app "Shed.app"

  # yt-dlp and deno are bundled inside the app, so no dependencies are needed.

  zap trash: [
    "~/Library/Application Support/Shed",
    "~/Library/Preferences/net.willdickerson.Shed.plist",
    "~/Library/Preferences/studio.thornbill.shed.plist",
    "~/Library/Caches/studio.thornbill.shed",
  ]
end
