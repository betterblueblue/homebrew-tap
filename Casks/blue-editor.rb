cask "blue-editor" do
  arch arm: "aarch64", intel: "x64"

  version "1.0.9"
  sha256 arm:   "f204844e8cda7cddecc717f15628fa98a65174b64ad398cdcdb683a87f961820",
         intel: "22d17c5dc73f4d82b0bf558b4e01f3ded2f865d827875d5211f14106c5268213"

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
