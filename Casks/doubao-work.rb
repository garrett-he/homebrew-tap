cask "doubao-work" do
  version "2.39.25"
  sha256 "b30f27e8d6803f9494748504011ce33c9d01563764199f1e791aba86f20923fb"

  url "https://lf-flow-web-cdn.doubao.com/obj/flow-doubao/doubao_pc/#{version}/DoubaoWork_universal_#{version}.dmg"
  name "Doubao Work"
  desc "AI work assistant for documents, slides, research and automation"
  homepage "https://www.doubao.com/work"

  livecheck do
    url "https://www.doubao.com/service/settings/v3/?device_platform=web&brand=doubaowork&aid=1044603"
    strategy :json do |json|
      json.dig("data", "settings", "saman_update_address", "version")
    end
  end

  auto_updates true
  depends_on macos: :monterey

  app "DoubaoWork.app"

  zap trash: [
    "~/Library/Application Support/DoubaoWork",
    "~/Library/Caches/com.work.pc.doubao",
    "~/Library/Caches/DoubaoWork",
    "~/Library/HTTPStorages/com.work.pc.doubao",
    "~/Library/Preferences/com.work.pc.doubao.plist",
    "~/Library/Saved Application State/com.work.pc.doubao.savedState",
  ]
end
