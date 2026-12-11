cask "snip-snip" do
  version "0.2.1"
  sha256 "85de13b16f0c80167a21e806ba52884eb3fa918424f4f61fd56d861f7dd31c96"

  url "https://github.com/k-dang/snip-snip/releases/download/v#{version}/snip-snip-#{version}-macos-universal.zip"
  name "snip-snip"
  desc "Screenshot and annotation tool"
  homepage "https://github.com/k-dang/snip-snip"

  app "snip-snip.app"

  # The app isn't notarized, so Gatekeeper would refuse to open it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/snip-snip.app"]
  end
end
