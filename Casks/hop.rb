cask "hop" do
  version "0.2.0"
  sha256 "c556d4f6cadb3198f7a68ed76017a364aa5b25876b8c073ef6837d9837faa4b5"

  url "https://github.com/Kaven-Raj/hop/releases/download/v#{version}/Hop-#{version}.zip"
  name "Hop"
  desc "Private hop/ short links served locally"
  homepage "https://github.com/Kaven-Raj/hop"

  depends_on macos: :ventura

  app "Hop.app"

  uninstall quit: "com.hop.Hop"

  zap trash: [
    "~/Library/Application Support/Hop",
    "~/Library/Logs/Hop",
    "~/Library/Preferences/com.hop.Hop.plist",
  ]

  caveats <<~EOS
    If macOS won't open Hop the first time, go to System Settings →
    Privacy & Security and click Open Anyway.

    Before uninstalling, choose Advanced → Remove Setup… in Hop's menu to undo
    the /etc/hosts entry and the forwarder it installs.

    `brew uninstall --zap` also deletes your saved links.
  EOS
end
