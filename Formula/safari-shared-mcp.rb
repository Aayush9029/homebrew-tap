class SafariSharedMcp < Formula
  desc "Share one Safari automation session across local MCP clients"
  homepage "https://github.com/Aayush9029/safari-shared-mcp"
  url "https://github.com/Aayush9029/safari-shared-mcp/releases/download/v0.1.0/safari-shared-mcp-0.1.0-universal-macos.tar.gz"
  sha256 "ef11c068dc74b00a03a56e47bfbe44c1893190e2633f228e74ae6f9478ea3338"
  license "MIT"

  depends_on macos: :sequoia

  def install
    bin.install "safari-shared-mcp"
  end

  def caveats
    <<~EOS
      In Safari 27 or later, enable "Allow remote automation and external agents".
      Run the following command once per macOS user.
        safari-shared-mcp install

      Configure each trusted MCP client to run #{opt_bin}/safari-shared-mcp
      with no arguments. Clients share the same signed-in Safari session.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/safari-shared-mcp --version")
    assert_match "Service: stopped", shell_output("#{bin}/safari-shared-mcp status")
  end
end
