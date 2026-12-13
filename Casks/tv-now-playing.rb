cask "tv-now-playing" do
  version "1.0.2"
  sha256 "237283c49fc86904e8b11a7ae9f23b22c27d97a7c155276a2d56d81c3a9c2f1d"

  url "https://github.com/Marloxo/tv-now-playing/releases/download/v#{version}/TV-Now-Playing.dmg"
  name "TV Now Playing"
  desc "Show and control what an Android TV is playing in the Mac's notch"
  homepage "https://github.com/Marloxo/tv-now-playing"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate
  depends_on cask: "android-platform-tools"

  app "TV Now Playing.app"

  postflight_steps do
    # The app is ad-hoc signed, not notarized: Gatekeeper refuses a quarantined copy.
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/TV Now Playing.app"], must_succeed: false
  end

  uninstall launchctl: "local.tvnowplaying",
            quit:      "local.tvnowplaying",
            delete:    "~/Library/LaunchAgents/local.tvnowplaying.plist"

  zap trash: [
    "~/Library/Application Support/TV Now Playing",
    "~/Library/Preferences/local.tvnowplaying.plist",
  ]

  caveats <<~EOS
    Open TV Now Playing once to start it: open -a "TV Now Playing"
    It then starts by itself at every login.

    Turn on Network debugging on the TV (Developer options), then play something.
    The first time, the TV asks to allow this Mac: choose Always allow.
    Setup guide: https://github.com/Marloxo/tv-now-playing#set-up-the-tv
  EOS
end
