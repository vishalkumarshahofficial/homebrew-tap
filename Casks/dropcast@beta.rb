cask "dropcast@beta" do
  version "1.0.0-beta.1"
  sha256 "527e45a0657615d1c8101e21788a322f5768f7d96b222ba3e492a6add00a1224"

  url "https://github.com/vishalkumarshahofficial/dropcast/releases/download/v#{version}/Dropcast-#{version}.dmg",
      verified: "github.com/vishalkumarshahofficial/dropcast/"
  name "Dropcast"
  desc "Drop it. Watch it. Keep working. Cast local movies to Android TV"
  homepage "https://vishalkumarshahofficial.github.io/dropcast"

  livecheck do
    url "https://github.com/vishalkumarshahofficial/dropcast/releases"
    regex(/v?(\d+(?:\.\d+)+-beta\.\d+)/i)
    strategy :github_releases
  end

  depends_on macos: ">= :ventura"

  app "Dropcast.app"

  zap trash: [
    "~/Library/Preferences/io.github.vishalkumarshahofficial.dropcast.plist",
    "~/Library/Caches/io.github.vishalkumarshahofficial.dropcast",
  ]

  caveats <<~EOS
    Dropcast is currently an ad-hoc signed public beta and is not notarized by Apple.
    On first launch, macOS Gatekeeper will block the app. To open it:
      1. Click "Done" (or "Cancel") on the Gatekeeper dialog.
      2. Open System Settings > Privacy & Security.
      3. Scroll down to the Security section and click "Open Anyway" next to Dropcast.
  EOS
end
