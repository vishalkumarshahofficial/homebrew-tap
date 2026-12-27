cask "dropcast@beta" do
  version "1.0.0-beta.1"
  sha256 "ae596ded51ca581d48e0b9cae9a420039489d05394def13f1f2016aa1f93a4ae"

  url "https://github.com/vishalkumarshahofficial/dropcast-releases/releases/download/v#{version}/Dropcast-#{version}.dmg",
      verified: "github.com/vishalkumarshahofficial/dropcast-releases/"
  name "Dropcast"
  desc "Drop it. Watch it. Keep working. Cast local movies to Android TV"
  homepage "https://vishalkumarshahofficial.github.io/dropcast-releases"

  livecheck do
    url "https://github.com/vishalkumarshahofficial/dropcast-releases/releases"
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
