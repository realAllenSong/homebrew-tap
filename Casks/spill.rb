cask "spill" do
  version "0.2.4"
  sha256 "7e3567c4d287ab3d6036e587116dc91ab021405ec45deb91ead43c57b77141dc"

  url "https://github.com/realAllenSong/Spill/releases/download/v#{version}/Spill-#{version}.zip"
  name "Spill"
  desc "Menu bar items behind the notch, one click away"
  homepage "https://realallensong.github.io/Spill/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The zip is built with scripts/build-app.sh, which builds for the Mac it runs on.
  # Remove this line if the release zip becomes universal.
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Spill.app"

  zap trash: "~/Library/Preferences/com.entropinia.spill.plist"

  caveats <<~EOS
    On first launch, allow Accessibility in System Settings, Privacy & Security.
    Screen Recording is optional and shows each item's real picture in the panel.
    Quit Bartender, Ice, Thaw or Hidden Bar first: they move the same menu bar items.
  EOS
end
