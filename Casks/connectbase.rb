# 이 파일은 connectbase 저장소의 desktop/scripts/update-brew-tap.mjs 가 만든다. 손으로 고치지 말 것.
cask "connectbase" do
  arch arm: "arm64", intel: "x64"

  version "0.2.4"
  sha256 arm:   "d9a9339aa2a8109a3b2d4aaa44f8075da8135484958067941c02d91a7feb159c",
         intel: "c761fabbeca9434fc0d0ffb95a44fe95d8dbd6530c0251024556864b3f91cc50"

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
