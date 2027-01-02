class Ytrs < Formula
  desc "Download video, audio and playlists with a terminal picker and local API"
  homepage "https://github.com/Aayush9029/ytrs"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Aayush9029/ytrs/releases/download/v0.1.3/ytrs-0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "83f05859d5c5e90356000078d50abe342056d2ebcdeb72f44533d5300e08d754"
    end
    on_intel do
      url "https://github.com/Aayush9029/ytrs/releases/download/v0.1.3/ytrs-0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "76490b57f2e541663581dc0c5408b84a795e9bc6427d0af16198c3dfe485388c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Aayush9029/ytrs/releases/download/v0.1.3/ytrs-0.1.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e95158da93bc7ce72de9b205961d1d7e400fafe6bf3a677c35ee2ad6ad71c4f1"
    end
    on_intel do
      url "https://github.com/Aayush9029/ytrs/releases/download/v0.1.3/ytrs-0.1.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "eb5f081cecb0bf19e14fbaf97af497938ae8425383d19c1a41c2b0ab1f9ec73f"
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
    assert_path_exists doc/"vendor/nanocodec-dsp/docs/licenses/libavc/NOTICE"
    assert_match version.to_s, shell_output("#{bin}/ytrs --version")
    route = JSON.parse(shell_output("#{bin}/ytrs --agent --route https://example.org/example.mp4"))
    assert_equal "generic", route.first.fetch("family")
    assert_equal "3.1.0", JSON.parse(shell_output("#{bin}/ytrs --openapi")).fetch("openapi")
  end
end
