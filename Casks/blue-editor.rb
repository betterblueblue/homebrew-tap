cask "blue-editor" do
  arch arm: "aarch64", intel: "x64"

  version "1.13.0"
  sha256 arm:   "3bbbd6a3791036c330d144ab89163ef85b8805dee64655ca8d7acb627fede19e",
         intel: "38751110fcf3e24402f7d8f0d5d56808e7cf914bf1e9bb39e0bfaeafc3ee2d90"

  url "https://github.com/betterblueblue/blue-editor/releases/download/v#{version}/Blue-Editor_#{version}_#{arch}.dmg"
  name "Blue Editor"
  desc "3.5MB 极轻、免费开源的本地所见即所得 Markdown 编辑器"
  homepage "https://github.com/betterblueblue/blue-editor"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Blue Editor.app"

  caveats <<~EOS
    Blue Editor 使用本地临时签名，尚未通过 Apple 公证。
    如果首次打开被 macOS 拦截，请先尝试打开一次，
    再前往「系统设置 → 隐私与安全性」选择「仍要打开」。
  EOS

  zap trash: [
    "~/Library/Application Support/blue.editor.v1",
    "~/Library/Caches/blue.editor.v1",
    "~/Library/Preferences/blue.editor.v1.plist",
    "~/Library/WebKit/blue.editor.v1",
  ]
end
