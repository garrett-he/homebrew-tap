cask "markdown-zen" do
  version "0.1.0"
  sha256 "5286a1ca34403d6930b1af38aa0623245ea52d3fc03916cb4d9dd5acef547032"

  url "https://github.com/garrett-he/markdown-zen/releases/download/v#{version}/Markdown.View_#{version}_aarch64.dmg"
  name "Markdown Zen"
  name "Markdown View"
  desc "Read-only Markdown viewer with KaTeX and Mermaid support"
  homepage "https://github.com/garrett-he/markdown-zen"

  livecheck do
    url :homepage
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Markdown View.app"

  zap trash: [
    "~/Library/Caches/com.garrett.markdown-view",
    "~/Library/Caches/markdown-view",
    "~/Library/Preferences/com.garrett.markdown-view.plist",
    "~/Library/WebKit/com.garrett.markdown-view",
    "~/Library/WebKit/markdown-view",
  ]
end
