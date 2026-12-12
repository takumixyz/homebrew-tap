cask "multi-platform-publisher" do
  version "1.0.0"
  sha256 "684e72fb6658c77bab2482b5bcbbe3392acc3aac68757b8d1f7239cb194cf213"

  url "https://github.com/takumixyz/multi-platform-publisher/releases/download/v#{version}/Multi-Platform-Publisher-#{version}-macos.zip"
  name "Multi-Platform Publisher"
  desc "Fill upload forms on 13 platforms from a local folder"
  homepage "https://github.com/takumixyz/multi-platform-publisher"

  depends_on macos: ">= :monterey"

  app "Multi-Platform Publisher.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-rd", "com.apple.quarantine", "#{appdir}/Multi-Platform Publisher.app"]
  end

  zap trash: [
    "~/Library/Application Support/fun.onefish.onefishPublisher",
    "~/Library/Caches/fun.onefish.onefishPublisher",
    "~/Library/Preferences/fun.onefish.onefishPublisher.plist",
    "~/Library/Saved Application State/fun.onefish.onefishPublisher.savedState",
  ]

  caveats <<~EOS
    The app is not notarized. This cask removes the quarantine
    attribute after install so macOS opens it without the
    unidentified-developer warning.
  EOS
end
