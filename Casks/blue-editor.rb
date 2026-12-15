cask "blue-editor" do
  arch arm: "aarch64", intel: "x64"

  version "1.3.4"
  sha256 arm:   "bcd16e27418853b6da5e315994146d21d84722bfefd36fd6b5edbc9347fbe07e",
         intel: "d6a98c69e85cef6559b7877603658c7045791ae04c62a56a50c3867fa1ec8942"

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
