cask "minimax-code" do
  arch arm: "-arm64"

  version "3.1.23"
  sha256 arm:   "840ea025e7fbb41069f97ea359f8eb6aad0e56088ab713f96378eae5094e9f9b",
         intel: "24db8ff33c52ecce2f25729dc3b9b258881517478fd40109162227584f3199b6"

  url "https://filecdn.minimax.chat/public/minimax-agent-prod/release/MiniMax%20Code-#{version}#{arch}.dmg"
  name "MiniMax Code"
  desc "AI coding and office assistant desktop app"
  homepage "https://code.minimax.cn/about"

  livecheck do
    url "https://filecdn.minimax.chat/public/minimax-agent-prod/release/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :monterey

  app "MiniMax Code.app"

  zap trash: [
    "~/Library/Application Support/MiniMax Code",
    "~/Library/Caches/@mmx-agentelectron-updater",
    "~/Library/Caches/com.minimax.agent.cn",
    "~/Library/HTTPStorages/com.minimax.agent.cn",
    "~/Library/Preferences/com.minimax.agent.cn.plist",
    "~/Library/Saved Application State/com.minimax.agent.cn.savedState",
  ]
end
