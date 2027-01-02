class Ytrs < Formula
  desc "Download video, audio and playlists with a terminal picker and local API"
  homepage "https://github.com/Aayush9029/ytrs"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Aayush9029/ytrs/releases/download/v0.1.2/ytrs-0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "fa4b447ee865a8a3fbd98751fa8dc8d296ff5fcff3252a1fb5f2af73be3a3c05"
    end
    on_intel do
      url "https://github.com/Aayush9029/ytrs/releases/download/v0.1.2/ytrs-0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "19ecb0ed1d1f4e1298294c51dc7b243d9c21ffe5e37077ed82cd37a3fcdc0d9e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Aayush9029/ytrs/releases/download/v0.1.2/ytrs-0.1.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "855f6a905ab1db0ca5b150cdd6f41b7e529d01ecc1b71030912b3d35e73076e0"
    end
    on_intel do
      url "https://github.com/Aayush9029/ytrs/releases/download/v0.1.2/ytrs-0.1.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6cca9dce3892b2a68ccd77f7eb86c18058d3c75b2d541c09915226fbc98a5d68"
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
