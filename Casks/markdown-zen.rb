cask "markdown-zen" do
  version "0.1.0"
  sha256 "162d37379424c8d54c576a70bc42a056bf2524d04b48fd9528c4933d329c5882"

  url "https://github.com/garrett-he/markdown-zen/releases/download/v#{version}/Markdown.Zen_#{version}_aarch64.dmg"
  name "Markdown Zen"
  desc "Read-only Markdown viewer with KaTeX and Mermaid support"
  homepage "https://github.com/garrett-he/markdown-zen"

  livecheck do
    url :homepage
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Markdown Zen.app"

  zap trash: [
    "~/Library/Caches/com.garrett.markdown-zen",
    "~/Library/Caches/markdown-zen",
    "~/Library/Preferences/com.garrett.markdown-zen.plist",
    "~/Library/WebKit/com.garrett.markdown-zen",
    "~/Library/WebKit/markdown-zen",
  ]
end
