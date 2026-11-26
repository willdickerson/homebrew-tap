cask "shed" do
  version "1.0.0-beta.9"
  sha256 "6c942cf89232172b1d5c8da0846e283626e2f15d754e5aea95adde7582601da2"

  url "https://github.com/willdickerson/shed-releases/releases/download/v#{version}/Shed-#{version}.dmg"
  name "Shed"
  desc "Local-only transcription tool for musicians"
  homepage "https://willdickerson.github.io/shed/"

  depends_on macos: :ventura

  app "Shed.app"

  zap trash: [
    "~/Library/Application Support/Shed",
    "~/Library/Preferences/net.willdickerson.Shed.plist",
  ]
end
