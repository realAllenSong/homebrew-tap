cask "asmo" do
  version "2.12.2"
  sha256 "a2a4295092f1305a7729737460ea9af1639e46276fdc3006a18bbe9a366e36f6"

  url "https://github.com/realAllenSong/ASMO/releases/download/v#{version}/ASMO-v#{version}-macOS.zip"
  name "ASMO"
  name "逐日"
  desc "Planner written like a document, with a CLI and MCP server for coding agents"
  homepage "https://asmo.entropinia.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "ASMO.app"

  zap trash: [
    "~/Library/Application Support/ASMO",
    "~/Library/Caches/com.realallensong.asmo",
    "~/Library/Containers/com.realallensong.asmo",
    "~/Library/Preferences/com.realallensong.asmo.plist",
  ]

  caveats <<~EOS
    On first launch, ASMO puts the `asmo` command in ~/.local/bin and connects
    Claude Code, Codex and the Claude desktop app. Calendar and Reminders access
    is asked for in the welcome.
  EOS
end
