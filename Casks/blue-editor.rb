cask "blue-editor" do
  arch arm: "aarch64", intel: "x64"

  version "1.3.1"
  sha256 arm:   "24eb36ac0cb13475bd1b7c562e526ded919f40733ad4a413261928f8406e400d",
         intel: "79c71dea2bc1ecbc6c2d573c6607f2dab442fec9dada0ab6d09a4f3604c8a213"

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
    Blue Editor 目前尚未代码签名。若首次打开被 macOS 拦截，可在安装时加 --no-quarantine：
      brew install --cask --no-quarantine blue-editor
    或安装后清除隔离属性：
      xattr -cr "/Applications/Blue Editor.app"
  EOS

  zap trash: [
    "~/Library/Application Support/blue.editor.v1",
    "~/Library/Caches/blue.editor.v1",
    "~/Library/Preferences/blue.editor.v1.plist",
    "~/Library/WebKit/blue.editor.v1",
  ]
end
