cask "glowlid" do
  version "1.0.1"
  sha256 "2e85d557cb889f19caaffc9adabd2b3b9c1c6f6b24412c9c03bb2b4f3a66c626"

  url "https://github.com/Marloxo/glowlid/releases/download/v#{version}/Glowlid.dmg"
  name "Glowlid"
  desc "Control Center toggles for a touchscreen MacBook Pro's touchscreen and lid logo"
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

  # The optional lid-logo root script and its sudoers rule (see enable-logo.sh); Homebrew asks for sudo only if they exist.
  uninstall quit:   "dev.glowlid",
            delete: [
              "/usr/local/sbin/glowlid-logo",
              "/etc/sudoers.d/glowlid-logo",
            ]

  caveats <<~EOS
    Open Glowlid once: open -a Glowlid. It then starts by itself at every login.
    Then add Glowlid to System Settings > Privacy & Security > Full Disk Access,
    and add Touchscreen (and Lid Logo) in Control Center > Edit Controls.
    The lid logo toggle needs root: see https://github.com/Marloxo/glowlid#lid-logo-optional-needs-root
  EOS
end
