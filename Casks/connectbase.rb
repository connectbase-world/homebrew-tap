# 이 파일은 connectbase 저장소의 desktop/scripts/update-brew-tap.mjs 가 만든다. 손으로 고치지 말 것.
cask "connectbase" do
  arch arm: "arm64", intel: "x64"

  version "0.2.5"
  sha256 arm:   "7bb30290292dd51aadf31ea49f51158ed231206ca6addf60d7d4b24a118797a3",
         intel: "299642131d653552ad21d91e5f59a5b96274e61f73e310075e3c5a3cae7a3a40"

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
