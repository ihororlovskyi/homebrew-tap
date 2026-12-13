cask "chytanka" do
  version "0.0.6"
  sha256 "0fda42b606ef214d51713f5e770e2273c525a2c946c921bff4d9bef1d42ef5a2"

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
