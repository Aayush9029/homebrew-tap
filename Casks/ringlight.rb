cask "ringlight" do
  version "2.0.0"
  sha256 "3dbe6b338c2d3ea39cb3c30ea139b1c66a7120164d4ffc14d443cc1c0c445b31"

  url "https://github.com/Aayush9029/RingLight/releases/download/v#{version}/RingLight-#{version}.dmg"
  name "RingLight"
  desc "Menu bar ring light overlay for the screen"
  homepage "https://github.com/Aayush9029/RingLight"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "RingLight.app"

  zap trash: "~/Library/Preferences/com.pokharelaayush.RingLight.plist"
end
