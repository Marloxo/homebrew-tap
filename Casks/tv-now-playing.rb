cask "tv-now-playing" do
  version "1.0.1"
  sha256 "e254271b152dec82f0ee2412a057dcd3328a2825cc283a1eca3af2328aabba04"

  url "https://github.com/Marloxo/tv-now-playing/releases/download/v#{version}/TV-Now-Playing-#{version}.zip"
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

  app "TV-Now-Playing-#{version}/TV Now Playing.app"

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
