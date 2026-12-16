cask "hop" do
  version "0.2.1"
  sha256 "63c75efc51b07011f017f6632fcdd5d72239e14c2baaa5953e9f0c5a73f70906"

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
