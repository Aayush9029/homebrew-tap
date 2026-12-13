cask "flare" do
  version "0.8.0,71"
  sha256 "56c3cdb55e05768a05d114ff4bec0f9491cdb1d55c6ff85828f4f154fe7b03cc"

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
