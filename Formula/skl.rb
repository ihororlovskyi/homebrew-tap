class Skl < Formula
  desc "Manage and audit skills for Claude Code, Codex, OpenCode and Pi"
  homepage "https://github.com/sentimony/skl-x"
  url "https://github.com/sentimony/skl-x/releases/download/v0.4.19/skl-x-0.4.19.tgz"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"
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
  # .tar.gz here: for .tar.xz Homebrew installs its own xz, which fails on an older glibc.
  on_linux do
    on_arm do
      resource "node" do
        url "https://nodejs.org/dist/v24.24.0/node-v24.24.0-linux-arm64.tar.gz"
        sha256 "b6f6681e3560e4d61ffbcd6686e25640624276f4b6b28015647bbeee0fb9a5a8"
      end
    end
    on_intel do
      resource "node" do
        url "https://nodejs.org/dist/v24.24.0/node-v24.24.0-linux-x64.tar.gz"
        sha256 "dde10a3a9dc4b3a942ecd0aef322dd9ed3ad869eebe7988cfba8101efd6ea937"
      end
    end
  end

  def install
    resource("node").stage do
      (libexec/"node").install "bin", "lib"
      # The notices of Node.js and of the libraries inside it go with its binary.
      (libexec/"node").install "LICENSE"
    end
    libexec.install "dist", "package.json"
    # `skl add` runs npx: the user's own one first, else the one of this Node.js.
    (bin/"skl").write <<~SH
      #!/bin/sh
      PATH="$PATH:#{libexec}/node/bin" exec "#{libexec}/node/bin/node" "#{libexec}/dist/cli.js" "$@"
    SH
  end

  test do
    ENV["SKL_X_NO_UPDATE_CHECK"] = "1"
    assert_equal version.to_s, shell_output("#{bin}/skl -v").strip
    assert_match "No skills in scope.", shell_output("#{bin}/skl ls")
  end
end
