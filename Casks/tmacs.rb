cask "tmacs" do
  version "0.5.1"
  sha256 "7ac93d48a70d341577bf4bc5fe2c4148ecf602e941b7b6bfc08ddd3f9c7b67ca"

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
