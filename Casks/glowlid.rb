cask "glowlid" do
  version "1.2.0"
  sha256 "f6c5f9462810f50273350b957fabef498d82b9985ce936dd8dde3ef288f26099"

  url "https://github.com/Marloxo/glowlid/releases/download/v#{version}/Glowlid.dmg"
  name "Glowlid"
  desc "Control Center toggles for a touchscreen MacBook Pro's touchscreen, font smoothing and lid logo"
  homepage "https://github.com/Marloxo/glowlid"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Glowlid.app"

  postflight_steps do
    # Ad-hoc signed, not notarized: Gatekeeper refuses a quarantined copy.
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Glowlid.app"], must_succeed: false
  end

  uninstall quit: "dev.glowlid"


  caveats <<~EOS
    Open Glowlid once: open -a Glowlid. It then starts by itself at every login.
    Then add Glowlid to System Settings > Privacy & Security > Full Disk Access,
    and add Touchscreen, Font Smoothing (and Lid Logo) in Control Center > Edit Controls.
    The lid logo toggle needs root: see https://github.com/Marloxo/glowlid#lid-logo-optional-needs-root
  EOS
end
