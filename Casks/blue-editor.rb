cask "blue-editor" do
  arch arm: "aarch64", intel: "x64"

  version "1.2.0"
  sha256 arm:   "3e429dda1f106763ba9569fe5b67b3aff4b167ff47e2f93283116e315c369bfe",
         intel: "a9ff6d4ab8528dcf3951bd20db9aa4fab1e40ce59ab89187d2e7a326bc2d2ccd"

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
