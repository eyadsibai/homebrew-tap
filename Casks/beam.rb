# Homebrew cask for Beam's menu-bar app. The tap's copy (eyadsibai/homebrew-tap,
# Casks/beam.rb) gets the release's version and sha256 from release.yml.
cask "beam" do
  version "0.13.0"
  sha256 "5638da3217a8024323fd0b4dc5207bc9cbbb9f3476665d9393bbf3d35c77e6f9"

  url "https://github.com/eyadsibai/rimokon/releases/download/v#{version}/Rimokon-macOS.zip"
  name "Rimokon"
  desc "Menu-bar remote for LG, Samsung, Android/Google and DLNA TVs and Sonos"
  homepage "https://github.com/eyadsibai/rimokon"

  conflicts_with cask: "eyadsibai/tap/rimokon"
  depends_on formula: "eyadsibai/tap/beam-tv"
  depends_on macos: ">= :ventura"

  app "Rimokon.app"

  # Built and ad-hoc signed by the release workflow, not notarized
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Rimokon.app"]
  end

  uninstall quit: "tv.beam.Beam"

  zap trash: "~/Library/Preferences/tv.beam.Beam.plist"

  caveats <<~EOS
    Beam is now Rimokon, and this app is Rimokon.app. To move to the new name, with
    your settings and TVs as they are:
      brew uninstall --cask beam
      brew uninstall --formula --force beam-tv
      brew install --formula eyadsibai/tap/rimokon
      brew install --cask eyadsibai/tap/rimokon
  EOS
end
