class BatutaBridge < Formula
  desc "Read and prompt local Claude Code and Codex sessions"
  homepage "https://github.com/ihororlovskyi/batuta-bridge"
  url "https://github.com/ihororlovskyi/batuta-bridge/releases/download/0.0.1/batuta-bridge-0.0.1.tar.gz"
  sha256 "0204bd5dc94c5a25e6797ad3749b39ead3bc3d0a845afbcacc2bd227b3f4977f"
  license "MIT"

  # The official build of Node.js, for this program only. The node formulae have no bottles for
  # older macOS versions: there they build from source and upgrade shared libraries.
  on_macos do
    on_arm do
      resource "node" do
        url "https://nodejs.org/dist/v24.24.0/node-v24.24.0-darwin-arm64.tar.xz"
        sha256 "b44dda7ea8b483f634fc68905757ce3f75f20a52467d748a12dfc364eb605960"
      end
    end
    on_intel do
      resource "node" do
        url "https://nodejs.org/dist/v24.24.0/node-v24.24.0-darwin-x64.tar.xz"
        sha256 "9f749d88dc6e897408052afabe47634f9543b3f79a1e019324cbc8adba4c4862"
      end
    end
  end
  on_linux do
    on_arm do
      resource "node" do
        url "https://nodejs.org/dist/v24.24.0/node-v24.24.0-linux-arm64.tar.xz"
        sha256 "1d72b6c0f94bed300f455af7a57c373b1b899cf6768c51176b336a200db5de31"
      end
    end
    on_intel do
      resource "node" do
        url "https://nodejs.org/dist/v24.24.0/node-v24.24.0-linux-x64.tar.xz"
        sha256 "e18f625c59096773a08eabc889e41a9b44a265478ca3ad36441b66f8216dde17"
      end
    end
  end

  conflicts_with "ast-bro", because: "both install `sb` binaries"

  def install
    resource("node").stage buildpath/"node"
    ENV.prepend_path "PATH", buildpath/"node/bin"
    system "npm", "ci", "--omit=dev", *std_npm_args(prefix: false)
    # Not under node_modules: Node.js does not run TypeScript from there.
    libexec.install "node_modules", "package.json", "src"
    (libexec/"bin").install "node/bin/node"
    # The notices of Node.js and of the libraries inside it go with its binary.
    libexec.install "node/LICENSE" => "LICENSE-node"
    # sb and session-bridge are the names from before the first public release.
    %w[batuta-bridge sb session-bridge].each do |name|
      (bin/name).write <<~SH
        #!/bin/sh
        exec "#{libexec}/bin/node" "#{libexec}/src/cli.ts" "$@"
      SH
    end
  end

  test do
    %w[batuta-bridge sb session-bridge].each do |name|
      assert_equal version.to_s, shell_output("#{bin}/#{name} --version").strip
    end
    assert_match "Usage: batuta-bridge", shell_output("#{bin}/batuta-bridge --help")
  end
end
