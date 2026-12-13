cask "chytanka" do
  version "0.0.5"
  sha256 "389b3084af8ac9b073f75fd8bbe109394f09d8f2a85b2b85eee76c8dab89bde2"

  url "https://github.com/ihororlovskyi/chytanka/releases/download/#{version}/Chytanka-#{version}.zip"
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
