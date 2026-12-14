cask "blue-editor" do
  arch arm: "aarch64", intel: "x64"

  version "1.3.2"
  sha256 arm:   "642dfab8cbbc22846133ce94db99e09c18b8c171926d1f4341a931ea179a5e8b",
         intel: "5e0be3f7d182397b889f75559f6a165a4eecb43785a56252e13f6efd06b393e8"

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
