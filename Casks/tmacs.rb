cask "tmacs" do
  version "0.4.0"
  sha256 "f9a7b671f6b72a110490a73640e690f753582dbcf5364c6263f2f13280bb78ee"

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
