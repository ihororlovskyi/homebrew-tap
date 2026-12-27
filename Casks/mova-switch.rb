cask "mova-switch" do
  version "0.0.3"
  sha256 "f71f5d6d0479bd1792faf79485db60e2ef9ea30ecbdcd3e69552fcb5fb892009"

  url "https://github.com/ihororlovskyi/mova-switch/releases/download/v#{version}/MovaSwitch-v#{version}.zip"
  name "MovaSwitch"
  desc "Menu bar app that fixes words typed in the wrong English or Ukrainian layout"
  homepage "https://github.com/ihororlovskyi/mova-switch"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MovaSwitch.app"

  uninstall quit: "com.ihororlovskyi.mova-switch"

  zap trash: "~/Library/Preferences/com.ihororlovskyi.mova-switch.plist"

  caveats <<~EOS
    MovaSwitch is ad-hoc signed and is not notarized. If macOS blocks the
    first launch, open System Settings → Privacy & Security and choose
    Open Anyway. Then allow MovaSwitch there under Input Monitoring and
    Accessibility. Every update needs these permissions again: remove the
    old MovaSwitch entry from both lists first.
  EOS
end
