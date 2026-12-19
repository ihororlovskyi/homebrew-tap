cask "chytanka" do
  version "0.0.7"
  sha256 "9f21d4957f608f9a756ddba6d950688dc4f80fb82ff54f3c62539d655a37d197"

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
