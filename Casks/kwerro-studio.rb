cask "kwerro-studio" do
  version "0.1.0"
  sha256 "d467a797987e9835c31d390985aed3a07790baed20a4db86678ca078f7bd217a"

  url "https://github.com/Kwerro/kwerro-studio/releases/download/v#{version}/Kwerro-Studio-#{version}-mac-universal.dmg"
  name "Kwerro Studio"
  desc "Free, open-source GUI for MongoDB"
  homepage "https://kwerro.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Kwerro Studio.app"

  zap trash: [
    "~/Library/Application Support/Kwerro Studio",
    "~/Library/Preferences/com.kwerro.studio.plist",
    "~/Library/Saved Application State/com.kwerro.studio.savedState",
  ]
end
