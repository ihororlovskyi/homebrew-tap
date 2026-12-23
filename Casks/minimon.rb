cask "minimon" do
  version "0.0.10"
  sha256 "ceb7a023f8445c68de5981b6bf17011a4bd867231e46bd11780c5007a2495837"

  url "https://github.com/ihororlovskyi/minimon/releases/download/v#{version}/minimon-#{version}.zip"
  name "MiniMon"
  desc "Menu bar monitor for CPU, GPU, and RAM on Apple Silicon Macs"
  homepage "https://github.com/ihororlovskyi/minimon"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "MiniMon.app"

  uninstall quit: "com.ihororlovskyi.minimon"

  caveats <<~EOS
    MiniMon is ad hoc signed and is not notarized. If macOS blocks the
    first launch, review the app in System Settings → Privacy & Security
    and use Open Anyway only if you trust the download.
  EOS
end
