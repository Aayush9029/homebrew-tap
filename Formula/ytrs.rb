class Ytrs < Formula
  desc "Download video, audio and playlists with a terminal picker and local API"
  homepage "https://github.com/Aayush9029/ytrs"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Aayush9029/ytrs/releases/download/v#{version}/ytrs-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "99b307205d0f5cdb479ca91bf5b77768659cda3e4d4b0da4853d90669dd974f2"
    end
    on_intel do
      url "https://github.com/Aayush9029/ytrs/releases/download/v#{version}/ytrs-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "bc1cab5ffa7c5e6676491f7bdb57ddc146fb63f70ba667ec8eda7220271a5282"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Aayush9029/ytrs/releases/download/v#{version}/ytrs-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3280537990363bcdd9e6aed75bc48ead6f48dcc75ddf2771b20e3d4b96eb22e6"
    end
    on_intel do
      url "https://github.com/Aayush9029/ytrs/releases/download/v#{version}/ytrs-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5265992e57db24f19dbf8c99895d16fd6a23d129c45475b5bea082fef58f3d64"
    end
  end

  def install
    bin.install "bin/ytrs"
    bash_completion.install "share/bash-completion/completions/ytrs"
    fish_completion.install "share/fish/vendor_completions.d/ytrs.fish"
    zsh_completion.install "share/zsh/site-functions/_ytrs"
    doc.install Dir["share/doc/ytrs/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ytrs --version")
    route = JSON.parse(shell_output("#{bin}/ytrs --agent --route https://example.org/example.mp4"))
    assert_equal "generic", route.first.fetch("family")
    assert_equal "3.1.0", JSON.parse(shell_output("#{bin}/ytrs --openapi")).fetch("openapi")
  end
end
