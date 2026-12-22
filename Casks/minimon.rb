cask "minimon" do
  version "0.0.8"
  sha256 "34659cdd9a3eacb77cdc9c1f7dcd32c52d8cc16bca90f94e79ce26dbd81bd717"

  url "https://github.com/ihororlovskyi/minimon/releases/download/v#{version}/minimon-#{version}.zip"
  name "Minimon"
  desc "Menu bar monitor for CPU, GPU, and RAM on Apple Silicon Macs"
  homepage "https://github.com/ihororlovskyi/minimon"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "minimon.app"

  uninstall quit: "com.ihororlovskyi.minimon"

  caveats <<~EOS
    Minimon is ad hoc signed and is not notarized. If macOS blocks the
    first launch, review the app in System Settings → Privacy & Security
    and use Open Anyway only if you trust the download.
  EOS
end
