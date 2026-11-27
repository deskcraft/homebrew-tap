cask "clockpane" do
  version "1.0.0"
  sha256 "d78d857ca0fb064d1c37ecfb728892d5f96345b3b7eb119d1d5a2d72e6339f66"

  url "https://github.com/deskcraft/clockpane/releases/download/v#{version}/Clockpane-#{version}.dmg"
  name "Clockpane"
  desc "Desktop clock with alarms, timers, Pomodoro, calendar events and world clocks"
  homepage "https://github.com/deskcraft/clockpane"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sequoia"

  app "Clockpane.app"

  uninstall quit: "io.github.deskcraft.clockpane"

  zap trash: "~/Library/Preferences/io.github.deskcraft.clockpane.plist"

  caveats <<~EOS
    Clockpane is not notarized by Apple. The first time you open it:
      1. Open Clockpane. When macOS says it couldn't verify the app, click "Done".
      2. Open System Settings > Privacy & Security and click "Open Anyway" next to Clockpane.
      3. Open Clockpane again and click "Open Anyway".

    Clockpane は Apple の公証を受けていないため、初めて開くときだけ次の手順が必要です。
      1. Clockpane を開き、確認できなかったと出たら「完了」を押す。
      2. システム設定 →「プライバシーとセキュリティ」で、Clockpane の横の「このまま開く」を押す。
      3. もう一度 Clockpane を開き、「このまま開く」を押す。
  EOS
end
