cask "kwerro-studio" do
  version "0.1.1"
  sha256 "ebc523d5e0c1e66930276c479a988d91a09716a7e82e22c76193d34d99260edb"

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
