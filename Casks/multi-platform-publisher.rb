cask "multi-platform-publisher" do
  version "1.2.0"
  sha256 "3b58823e597447f2737aae62102579bb3b76aeb612795f282041cbccdbd5db1c"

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

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Multi-Platform Publisher.app"]
  end

  uninstall quit: "com.takumixyz.multiPlatformPublisher"

  zap trash: [
    "~/.multi-platform-publisher",
    "~/.multi-platform-publisher-flutter",
    "~/.onefish",
    "~/.onefish-flutter",
    "~/Library/Application Support/com.takumixyz.multiPlatformPublisher",
    "~/Library/Application Support/fun.onefish.onefishPublisher",
    "~/Library/Caches/com.takumixyz.multiPlatformPublisher",
    "~/Library/Caches/fun.onefish.onefishPublisher",
    "~/Library/Containers/com.takumixyz.multiPlatformPublisher",
    "~/Library/Containers/fun.onefish.onefishPublisher",
    "~/Library/HTTPStorages/com.takumixyz.multiPlatformPublisher",
    "~/Library/HTTPStorages/fun.onefish.onefishPublisher",
    "~/Library/Logs/com.takumixyz.multiPlatformPublisher",
    "~/Library/Logs/fun.onefish.onefishPublisher",
    "~/Library/Preferences/com.takumixyz.multiPlatformPublisher.plist",
    "~/Library/Preferences/fun.onefish.onefishPublisher.plist",
    "~/Library/Saved Application State/com.takumixyz.multiPlatformPublisher.savedState",
    "~/Library/Saved Application State/fun.onefish.onefishPublisher.savedState",
    "~/Library/WebKit/com.takumixyz.multiPlatformPublisher",
    "~/Library/WebKit/fun.onefish.onefishPublisher",
  ]

  caveats <<~EOS
    The app is ad-hoc signed and not notarized. This cask removes the
    quarantine attribute after install so it opens without the Gatekeeper
    prompt.

    Uninstall keeps your data by default:
      brew uninstall --cask multi-platform-publisher
    To also delete settings, the sign-in profile, and snapshots:
      brew uninstall --zap --cask multi-platform-publisher
  EOS
end
