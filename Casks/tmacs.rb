cask "tmacs" do
  version "0.3.0"
  sha256 "f791133c1b5d55e00d4d111cb5a51c31485f411a5ae46e230d8aa12f367ef760"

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
