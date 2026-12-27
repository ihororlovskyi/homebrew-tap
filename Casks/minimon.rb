cask "minimon" do
  version "0.0.11"
  sha256 "8010cf31bf9cfc48e545ac770fc6d9d2003e3584299dcf12112baaa0ae84738c"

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
