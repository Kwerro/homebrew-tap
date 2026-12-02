cask "kwerro-studio" do
  version "0.1.0"
  sha256 "d467a797987e9835c31d390985aed3a07790baed20a4db86678ca078f7bd217a"

  url "https://github.com/Kwerro/kwerro-studio/releases/download/v#{version}/Kwerro-Studio-#{version}-mac-universal.dmg"
  name "Kwerro Studio"
  desc "Free, open-source GUI for MongoDB"
  homepage "https://kwerro.com/"

  # The download page lists the newest release, pre-releases included.
  livecheck do
    url "https://kwerro.com/download"
    regex(/Kwerro[._-]Studio[._-]v?(\d+(?:\.\d+)+)[._-]mac[._-]universal\.dmg/i)
  end

  depends_on macos: :ventura

  app "Kwerro Studio.app"

  zap trash: [
    "~/Library/Application Support/Kwerro Studio",
    "~/Library/Preferences/com.kwerro.studio.plist",
    "~/Library/Saved Application State/com.kwerro.studio.savedState",
  ]
end
