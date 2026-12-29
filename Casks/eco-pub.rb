cask "eco-pub" do
  version "0.0.1"
  sha256 "c44602c1ce1af55f49d478d9c6384b684384b2544e0f6216dee78f8790ed5d76"

  url "https://github.com/ihororlovskyi/eco-pub/releases/download/#{version}/EcoPub-v#{version}.zip"
  name "EcoPub"
  desc "Menu bar app for EcoFlow STREAM batteries, power stations and smart plugs"
  homepage "https://github.com/ihororlovskyi/eco-pub"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "EcoPub.app"

  uninstall quit: "com.ihororlovskyi.efbr"

  zap trash: "~/Library/Preferences/com.ihororlovskyi.efbr.plist"

  caveats <<~EOS
    EcoPub is ad-hoc signed and is not notarized. If macOS blocks the first
    launch, open System Settings → Privacy & Security and choose Open Anyway.
    macOS may ask to let EcoPub read its Keychain item after an update.
    Uninstalling keeps the EcoFlow keys in the login Keychain. To delete them:
      security delete-generic-password -s com.ihororlovskyi.efbr
  EOS
end
