cask "blue-editor" do
  arch arm: "aarch64", intel: "x64"

  version "1.9.7"
  sha256 arm:   "23fe08cba77c9112f985243e3a477343119833cfd31bf6d8450c76b96510c542",
         intel: "41b70bc6d4ba181c002419095d204c37c3d054f7146f264a603eabdd16ef1f3e"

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
