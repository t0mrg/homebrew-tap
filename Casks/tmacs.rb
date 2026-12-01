cask "tmacs" do
  version "0.2.2"
  sha256 "8c8b55b9b51d679a6fd299182a4b55f1ccbd58ae4fc368a928e64f0970d882ce"

  url "https://github.com/t0mrg/TMacs/releases/download/v#{version}/TMacs.dmg"
  name "TMacs"
  desc "Native macOS client for remote tmux sessions over SSH"
  homepage "https://github.com/t0mrg/TMacs"

  depends_on macos: :sequoia

  app "TMacs.app"

  # Only needed while the app is not notarised
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/TMacs.app"]
  end

  zap trash: [
    "~/.tmacs",
    "~/Library/Application Support/TMacs",
    "~/Library/Preferences/io.github.t0mrg.TMacs.plist",
    "~/Library/Saved Application State/io.github.t0mrg.TMacs.savedState",
  ]
end
