# 由发布流程手写维护：dmg 由本地构建（macOS 版没进 CI），升版本时改 version 与 sha256。
cask "elysia" do
  version "1.6.0"
  sha256 "cac99e9bbc9ff327e678d81aa3da2f7b9833c0063ba3a2fca8b714ae93ec3be8"

  url "https://github.com/Sha0huaZhang/Elysia/releases/download/v#{version}/Elysia-#{version}.dmg"
  name "Elysia"
  desc "The missing graphical interface of Apple Music"
  homepage "https://github.com/Sha0huaZhang/Elysia"

  depends_on macos: ">= :ventura"

  app "Elysia.app"

  caveats <<~EOS
    Elysia 用 Apple Development 证书签名、未公证，首次打开若被 Gatekeeper 拦下，
    请右键 →「打开」，或执行：
      xattr -dr com.apple.quarantine "#{appdir}/Elysia.app"
  EOS

  zap trash: [
    "~/Library/Logs/Elysia.log",
    "~/Library/Logs/Elysia-list.txt",
    "~/Library/Preferences/org.macwave.Elysia.plist",
    "~/Library/Saved Application State/org.macwave.Elysia.savedState",
  ]
end
