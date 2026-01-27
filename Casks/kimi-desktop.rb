cask "kimi-desktop" do
  arch arm: "mac", intel: "macos_x64"

  version "3.2.31"
  sha256 arm:   "9184c573e1caa66c8ffd227ff1bbce5e21b3c0ae3050ecf81eceb71cac821aee",
         intel: "8d01dc8bb6f371b1f2ce2241620b8aa70e88287f73318253ff3f9f5f29ff9153"

  url "https://kimi-img.moonshot.cn/app/download/#{arch}/kimi_#{version}.dmg"
  name "Kimi"
  desc "AI assistant desktop app from Moonshot AI"
  homepage "https://www.kimi.com/"

  livecheck do
    url "https://appsupport.moonshot.cn/api/app/pkg/latest/macos/download"
    strategy :header_match
  end

  auto_updates true
  conflicts_with cask: "kimi"
  depends_on macos: ">= :monterey"

  app "Kimi Installer.app/Contents/Helpers/Kimi.app"

  zap trash: [
    "~/.kimi-webbridge",
    "~/.kimi-work",
    "~/Library/Application Scripts/com.moonshot.kimichat.share",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.moonshot.kimichat.sfl*",
    "~/Library/Application Support/kimi",
    "~/Library/Application Support/kimi-desktop",
    "~/Library/Caches/KimiAppCache",
    "~/Library/Caches/com.moonshot.kimichat",
    "~/Library/Caches/kimi-desktop-updater",
    "~/Library/Containers/com.moonshot.kimichat.share",
    "~/Library/HTTPStorages/com.moonshot.kimichat",
    "~/Library/Logs/kimi-desktop",
    "~/Library/Preferences/com.moonshot.kimichat.plist",
  ]
end
