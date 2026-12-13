cask "flare" do
  version "0.8.0,79"
  sha256 "718031ad701e72c19c41a4fb5884b4582ed8675070288a76ffdcac9778f371f6"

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
