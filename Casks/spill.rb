cask "spill" do
  version "0.2.0"
  sha256 "ea3d748391fc080a86936e29978cbfe0e730474728c39bdf1e7d84f3781cde3b"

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
