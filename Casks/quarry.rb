cask "quarry" do
  version "0.2.0-beta.10"
  sha256 "a221e1501533a0bd378b7588863cb5841f4a25c9cf3df6c3ce571e536edebe15"

  url "https://github.com/danchamorro/quarry/releases/download/v#{version}/Quarry-v#{version}-macos-arm64.dmg"
  name "Quarry"
  desc "GPU-accelerated editor for multi-gigabyte CSV and delimited text files"
  homepage "https://quarrycsv.com/"

  livecheck do
    url "https://updates.quarrycsv.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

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
