cask "flare" do
  version "0.8.0,73"
  sha256 "85a6b3cf444e490eb140372ca4319c74f8edfe12e09296f796ebb283018cbd09"

  url "https://github.com/Aayush9029/flare-releases/releases/download/v#{version.csv.first}%2B#{version.csv.second}/Flare-#{version.csv.first}.dmg"
  name "Flare"
  desc "Floating AI chat with screenshots and OpenAI voice"
  homepage "https://aayush9029.github.io/flare-releases/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)\+(\d+)$/i)
    strategy :github_latest do |json, regex|
      match = json["tag_name"]&.match(regex)
      next if match.blank?

      "#{match[1]},#{match[2]}"
    end
  end

  depends_on macos: :tahoe

  app "Flare.app"

  zap trash: [
    "~/Library/Application Support/Flare",
    "~/Library/Preferences/ca.optimalapps.flare.plist",
  ]
end
