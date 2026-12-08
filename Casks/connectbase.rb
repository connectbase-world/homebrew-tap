# 이 파일은 connectbase 저장소의 desktop/scripts/update-brew-tap.mjs 가 만든다. 손으로 고치지 말 것.
cask "connectbase" do
  arch arm: "arm64", intel: "x64"

  version "0.2.0"
  sha256 arm:   "374d531ca619dab8f6d4bee27dfe7306b33098d4719e000edea9511d0484cb83",
         intel: "8108154eee70d369723d69d28b4d4540dff5ca1bf91833978743a1c05a5f208b"

  url "https://objectstorage.ap-chuncheon-1.oraclecloud.com/n/axryec8zhjr9/b/connect-base-public-sdk/o/desktop/ConnectBase-#{version}-#{arch}.dmg"
  name "ConnectBase"
  desc "ConnectBase 콘솔과 팀 채널 알림"
  homepage "https://connectbase.world/download"

  livecheck do
    url "https://objectstorage.ap-chuncheon-1.oraclecloud.com/n/axryec8zhjr9/b/connect-base-public-sdk/o/desktop/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: ">= :big_sur"

  app "ConnectBase.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/ConnectBase.app"]
  end

  uninstall quit: "world.connectbase.desktop"

  zap trash: [
    "~/Library/Application Support/ConnectBase",
    "~/Library/Caches/world.connectbase.desktop",
    "~/Library/Caches/world.connectbase.desktop.ShipIt",
    "~/Library/Logs/ConnectBase",
    "~/Library/Preferences/world.connectbase.desktop.plist",
    "~/Library/Saved Application State/world.connectbase.desktop.savedState",
  ]
end
