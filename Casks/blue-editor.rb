cask "blue-editor" do
  arch arm: "aarch64", intel: "x64"

  version "1.9.8"
  sha256 arm:   "2f1476409f6a2ffbafe717754de244f8d3a6e38b66be2b8910c214d50fdd1a9d",
         intel: "08e8f6d5d1aa8c1bbe2993a7b1b04760d85214a123cc25c51f3dcd8a6b36d7ee"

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
