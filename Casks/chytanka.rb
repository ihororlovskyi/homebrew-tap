cask "chytanka" do
  version "0.0.12"
  sha256 "e1c154816f13721932033334f1cb530f3b264c77c504af5d2befaf45ce7dc008"

  url "https://github.com/ihororlovskyi/chytanka/releases/download/v#{version}/Chytanka-v#{version}.zip"
  name "Chytanka"
  desc "Menu bar app that reads the selected text aloud in Ukrainian"
  homepage "https://github.com/ihororlovskyi/chytanka"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Chytanka.app"

  uninstall quit: "com.ihororlovskyi.chytanka"

  zap trash: [
    "/tmp/chytanka-update.log",
    "~/Library/Preferences/com.ihororlovskyi.chytanka.plist",
  ]

  caveats <<~EOS
    Chytanka is ad-hoc signed. On first launch, open /Applications, right-click
    Chytanka.app, choose Open, then confirm Open. Then allow it in
    System Settings → Privacy & Security → Accessibility.
  EOS
end
