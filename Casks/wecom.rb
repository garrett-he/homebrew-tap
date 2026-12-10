cask "wecom" do
  on_arm do
    version "5.0.16.95149"
    sha256 "b06c87e968603ea32754f9a10e4e3e72e1e9ece41902383cf66d24907dcf6c53"

    url "https://dldir1.qq.com/foxmail/wecom-mac/updatebzl/WeCom_#{version}_Apple.dmg"

    livecheck do
      url "https://work.weixin.qq.com/wework_admin/commdownload?platform=mac_arm64&from=wwindex"
      strategy :header_match
    end
  end
  on_intel do
    version "5.0.16.91372"
    sha256 "f7f5f03109b04035c38b8f15a488d472ccae336ff128b133867d28db3a9b7dab"

    url "https://dldir1.qq.com/foxmail/wecom-mac/updatebzl/WeCom_#{version}_Intel.dmg"

    livecheck do
      url "https://work.weixin.qq.com/wework_admin/commdownload?platform=mac&from=wwindex"
      strategy :header_match
    end
  end

  name "WeChat Work"
  name "企业微信"
  desc "Messaging and calling application for Tencent WeChat Work"
  homepage "https://work.weixin.qq.com/"

  auto_updates true
  depends_on :macos

  app "企业微信.app", target: "/Applications/企业微信.app"

  uninstall quit: "com.tencent.WeWorkMac"

  zap trash: [
    "~/Library/Application Scripts/88L2Q4487U.com.tencent.WeWorkMac",
    "~/Library/Application Scripts/88L2Q4487U.com.tencent.WeWorkMac.dev",
    "~/Library/Application Scripts/88L2Q4487U.com.tencent.WeWorkMac.IPCHelper",
    "~/Library/Application Scripts/88L2Q4487U.com.tencent.WeWorkMacDebug",
    "~/Library/Application Scripts/88L2Q4487U.com.tencent.WeWorkMacUIDev",
    "~/Library/Application Scripts/com.tencent.WeWorkMac",
    "~/Library/Containers/88L2Q4487U.com.tencent.WeWorkMac",
    "~/Library/Containers/88L2Q4487U.com.tencent.WeWorkMac.dev",
    "~/Library/Containers/88L2Q4487U.com.tencent.WeWorkMac.IPCHelper",
    "~/Library/Containers/88L2Q4487U.com.tencent.WeWorkMacDebug",
    "~/Library/Containers/88L2Q4487U.com.tencent.WeWorkMacUIDev",
    "~/Library/Containers/com.tencent.WeWorkMac",
    "~/Library/Group Containers/88L2Q4487U.com.tencent.WeWorkMac*",
  ]
end
