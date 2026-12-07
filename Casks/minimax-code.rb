cask "minimax-code" do
  arch arm: "-arm64"

  version "3.1.24"
  sha256 arm:   "950dbbc06fdea52cdc70ae9257afe107157781bac9304e31e8ea144fa0e66b2e",
         intel: "f78e813f02dfa7e12c6410408ece64ec01c6b1945c7eaa8ff5fc3c1685c09b78"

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
