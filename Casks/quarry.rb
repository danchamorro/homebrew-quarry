cask "quarry" do
  version "0.2.0-beta.9"
  sha256 "2d70a071eba95e9c317098938239fead0f358b8dc4f2f8c1e690e07636f50a75"

  url "https://github.com/danchamorro/quarry/releases/download/v#{version}/Quarry-v#{version}-macos-arm64.dmg",
      verified: "github.com/danchamorro/quarry/"
  name "Quarry"
  desc "GPU-accelerated editor for multi-gigabyte CSV and delimited text files"
  homepage "https://quarrycsv.com/"

  livecheck do
    url "https://updates.quarrycsv.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :big_sur"

  app "Quarry.app"

  zap trash: [
    "~/.config/quarry",
    "~/Library/Application Support/Quarry",
    "~/Library/Caches/io.github.danchamorro.quarry",
    "~/Library/Caches/Quarry",
    "~/Library/HTTPStorages/io.github.danchamorro.quarry",
    "~/Library/Preferences/io.github.danchamorro.quarry.plist",
  ]
end
