cask "snaply" do
  version "0.2.0"
  sha256 "c45136073e3c3306dfd6dc6a86c96f44945857e998f0d5d7ce72ea9942d26d71"

  url "https://github.com/dever-labs/snaply/releases/download/v#{version}/Snaply-#{version}.zip"
  name "Snaply"
  desc "Snap windows into custom zones by dragging or with shortcuts"
  homepage "https://github.com/dever-labs/snaply"

  depends_on macos: ">= :ventura"

  app "Snaply.app"

  # Releases that are not notarized by Apple would be blocked by Gatekeeper on
  # first launch; dropping the quarantine flag avoids that. It is a no-op for
  # notarized builds.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-rd", "com.apple.quarantine", "#{appdir}/Snaply.app"]
  end

  uninstall quit: "com.deverlabs.snaply"

  zap trash: [
    "~/Library/Application Support/Snaply",
    "~/Library/Preferences/com.deverlabs.snaply.plist",
  ]

  caveats <<~EOS
    Snaply needs Accessibility access to move windows:
      System Settings > Privacy & Security > Accessibility > Snaply
    Start it once from Applications; it then lives in the menu bar.
  EOS
end
