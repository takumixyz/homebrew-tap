cask "multi-platform-publisher" do
  version "1.0.0"
  sha256 "684e72fb6658c77bab2482b5bcbbe3392acc3aac68757b8d1f7239cb194cf213"

  url "https://github.com/takumixyz/multi-platform-publisher/releases/download/v#{version}/Multi-Platform-Publisher-#{version}-macos.zip"
  name "Multi-Platform Publisher"
  desc "Fills upload forms on 13 platforms from a local folder; never clicks Publish"
  homepage "https://github.com/takumixyz/multi-platform-publisher"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "Multi-Platform Publisher.app"

  # The app is ad-hoc signed and not notarized. Homebrew downloads carry the
  # com.apple.quarantine attribute, which makes Gatekeeper block first launch;
  # remove it so the app opens directly.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Multi-Platform Publisher.app"]
  end

  zap trash: [
    "~/Library/Application Support/fun.onefish.onefishPublisher",
    "~/Library/Caches/fun.onefish.onefishPublisher",
    "~/Library/Preferences/fun.onefish.onefishPublisher.plist",
    "~/Library/Saved Application State/fun.onefish.onefishPublisher.savedState",
  ]

  caveats <<~EOS
    The app is ad-hoc signed and not notarized. This cask removes the
    quarantine attribute after install so it opens without the Gatekeeper
    prompt. Source and releases:
      https://github.com/takumixyz/multi-platform-publisher
  EOS
end
