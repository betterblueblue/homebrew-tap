cask "blue-editor" do
  arch arm: "aarch64", intel: "x64"

  version "1.5.0"
  sha256 arm:   "3a0d4360406b3d33c392e1b21d464ec743f9378ae6bd2af7e7e030f94415b918",
         intel: "092ebbcb8e45fa50a99c24d163c1ae10fa552bdddd93a30360e8473d6300acd3"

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
