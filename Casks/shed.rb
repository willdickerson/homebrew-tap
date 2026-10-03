cask "shed" do
  version "1.0.0-beta.8"
  sha256 "164564393477d90c1c0a070e87ea2446d798a0657cb5b9ef00390e3e4824339c"

  url "https://github.com/willdickerson/shed/releases/download/v#{version}/Shed-#{version}.dmg"
  name "Shed"
  desc "Local-only transcription tool for musicians"
  homepage "https://github.com/willdickerson/shed"

  depends_on macos: :ventura

  app "Shed.app"

  zap trash: [
    "~/Library/Application Support/Shed",
    "~/Library/Preferences/net.willdickerson.Shed.plist",
  ]
end
