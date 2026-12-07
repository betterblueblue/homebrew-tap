cask "blue-editor" do
  arch arm: "aarch64", intel: "x64"

  version "1.0.8"
  sha256 arm:   "7dcaebe4050a521080b157d68bf1c4d7aeebb0944b9ed598083f45513f7b66f9",
         intel: "b5a0048b30d0baa57b78ae39419644e4bad33c51bfbae907914001c450e1375b"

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
