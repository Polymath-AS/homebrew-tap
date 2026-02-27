cask "bobrwhisper" do
  version :latest
  sha256 :no_check

  url "https://github.com/polymath-as/bobrwhisper/releases/download/tip/bobrwhisper-macos-arm64.zip",
      verified: "github.com/polymath-as/bobrwhisper/"
  name "BobrWhisper"
  desc "Local-first, privacy-first voice-to-text for macOS"
  homepage "https://github.com/polymath-as/bobrwhisper"
  auto_updates true

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "BobrWhisper.app"

  zap trash: [
    "~/Library/Application Support/BobrWhisper",
    "~/Library/Caches/BobrWhisper",
    "~/Library/Preferences/com.bobrwhisper.app.plist",
  ]
end
