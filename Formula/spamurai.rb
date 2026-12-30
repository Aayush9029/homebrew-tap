class Spamurai < Formula
  desc "Cut spam out of Apple Messages"
  homepage "https://github.com/Aayush9029/spamurai"
  url "https://github.com/Aayush9029/spamurai/releases/download/v0.1.0/spamurai-0.1.0-arm64-macos.tar.gz"
  sha256 "85a0e21001579d2eb671796c4559959db6c682de861f5c7baa1f69b3011ac1ee"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  def install
    bin.install "spamurai"
    generate_completions_from_executable(bin/"spamurai", "completions")
  end

  def caveats
    <<~EOS
      Set OPENAI_API_KEY, and give your terminal Full Disk Access and Accessibility
      in System Settings > Privacy & Security. Then run:
        spamurai doctor
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/spamurai --version")
    assert_match "--dry-run", shell_output("#{bin}/spamurai clean --help")
  end
end
